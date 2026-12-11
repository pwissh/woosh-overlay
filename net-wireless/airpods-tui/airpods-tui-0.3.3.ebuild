# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.89.0"

CRATES="
	aes@0.9.3
	aho-corasick@1.1.4
	allocator-api2@0.2.21
	anstream@0.6.21
	anstyle-parse@0.2.7
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.13
	anyhow@1.0.102
	async-broadcast@0.7.2
	async-recursion@1.1.1
	async-trait@0.1.89
	autocfg@1.5.0
	bitflags@2.11.0
	block-padding@0.4.2
	bluer@0.17.4
	bumpalo@3.20.2
	bytes@1.11.1
	cassowary@0.3.0
	castaway@0.2.4
	cbc@0.2.1
	cfg-if@1.0.4
	cfg_aliases@0.2.1
	cipher@0.5.2
	clap@4.5.60
	clap_builder@4.5.60
	clap_derive@4.5.55
	clap_lex@1.0.0
	colorchoice@1.0.4
	compact_str@0.8.1
	concurrent-queue@2.5.0
	cpubits@0.1.1
	cpufeatures@0.3.1
	crossbeam-utils@0.8.21
	crossterm@0.28.1
	crossterm_winapi@0.9.1
	crypto-common@0.2.2
	custom_debug@0.6.2
	custom_debug_derive@0.6.2
	darling@0.20.11
	darling@0.23.0
	darling_core@0.20.11
	darling_core@0.23.0
	darling_macro@0.20.11
	darling_macro@0.23.0
	dbus-crossroads@0.5.3
	dbus-tokio@0.7.6
	dbus@0.9.10
	displaydoc@0.2.5
	either@1.15.0
	endi@1.1.1
	enumflags2@0.7.12
	enumflags2_derive@0.7.12
	env_filter@1.0.0
	env_logger@0.11.9
	equivalent@1.0.2
	errno@0.3.14
	event-listener-strategy@0.5.4
	event-listener@5.4.1
	fastrand@2.3.0
	fnv@1.0.7
	foldhash@0.1.5
	futures-channel@0.3.32
	futures-core@0.3.32
	futures-executor@0.3.32
	futures-io@0.3.32
	futures-lite@2.6.1
	futures-macro@0.3.32
	futures-sink@0.3.32
	futures-task@0.3.32
	futures-util@0.3.32
	futures@0.3.32
	getrandom@0.4.1
	hashbrown@0.15.5
	hashbrown@0.16.1
	heck@0.5.0
	hex@0.4.3
	hybrid-array@0.4.15
	id-arena@2.3.0
	ident_case@1.0.1
	indexmap@2.13.0
	indoc@2.0.7
	inout@0.2.2
	instability@0.3.11
	is_terminal_polyfill@1.70.2
	itertools@0.13.0
	itoa@1.0.17
	jiff-static@0.2.21
	jiff@0.2.21
	js-sys@0.3.91
	lazy_static@1.5.0
	leb128fmt@0.1.0
	libc@0.2.182
	libdbus-sys@0.2.7
	libpulse-binding@2.30.1
	libpulse-sys@1.23.0
	linux-raw-sys@0.12.1
	linux-raw-sys@0.4.15
	lock_api@0.4.14
	log@0.4.29
	lru@0.12.5
	macaddr@1.0.1
	memchr@2.8.0
	memoffset@0.9.1
	mio@1.1.1
	nix@0.29.0
	num-derive@0.4.2
	num-traits@0.2.19
	once_cell@1.21.3
	once_cell_polyfill@1.70.2
	ordered-stream@0.2.0
	parking@2.2.1
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	paste@1.0.15
	pin-project-internal@1.1.11
	pin-project-lite@0.2.17
	pin-project@1.1.11
	pkg-config@0.3.32
	portable-atomic-util@0.2.5
	portable-atomic@1.13.1
	prettyplease@0.2.37
	proc-macro-crate@3.4.0
	proc-macro2@1.0.106
	quote@1.0.44
	r-efi@5.3.0
	ratatui@0.29.0
	redox_syscall@0.5.18
	regex-automata@0.4.14
	regex-syntax@0.8.10
	regex@1.12.3
	rustix@0.38.44
	rustix@1.1.4
	rustversion@1.0.22
	ryu@1.0.23
	scopeguard@1.2.0
	semver@1.0.27
	serde@1.0.228
	serde_core@1.0.228
	serde_derive@1.0.228
	serde_json@1.0.149
	serde_repr@0.1.20
	serde_spanned@0.6.9
	signal-hook-mio@0.2.5
	signal-hook-registry@1.4.8
	signal-hook@0.3.18
	slab@0.4.12
	smallvec@1.15.1
	socket2@0.6.2
	static_assertions@1.1.0
	strsim@0.11.1
	strum@0.26.3
	strum_macros@0.26.4
	syn@2.0.117
	synstructure@0.13.2
	tempfile@3.26.0
	tokio-macros@2.6.0
	tokio-stream@0.1.18
	tokio@1.49.0
	toml@0.8.23
	toml_datetime@0.6.11
	toml_datetime@0.7.5+spec-1.1.0
	toml_edit@0.22.27
	toml_edit@0.23.10+spec-1.0.0
	toml_parser@1.0.9+spec-1.1.0
	toml_write@0.1.2
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing@0.1.44
	typenum@1.20.1
	uds_windows@1.1.0
	unicode-ident@1.0.24
	unicode-segmentation@1.12.0
	unicode-truncate@1.1.0
	unicode-width@0.1.14
	unicode-width@0.2.0
	unicode-xid@0.2.6
	utf8parse@0.2.2
	uuid@1.21.0
	wasi@0.11.1+wasi-snapshot-preview1
	wasip2@1.0.2+wasi-0.2.9
	wasip3@0.4.0+wasi-0.3.0-rc-2026-01-06
	wasm-bindgen-macro-support@0.2.114
	wasm-bindgen-macro@0.2.114
	wasm-bindgen-shared@0.2.114
	wasm-bindgen@0.2.114
	wasm-encoder@0.244.0
	wasm-metadata@0.244.0
	wasmparser@0.244.0
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	windows-link@0.2.1
	windows-sys@0.59.0
	windows-sys@0.60.2
	windows-sys@0.61.2
	windows-targets@0.52.6
	windows-targets@0.53.5
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_gnullvm@0.53.1
	windows_aarch64_msvc@0.52.6
	windows_aarch64_msvc@0.53.1
	windows_i686_gnu@0.52.6
	windows_i686_gnu@0.53.1
	windows_i686_gnullvm@0.52.6
	windows_i686_gnullvm@0.53.1
	windows_i686_msvc@0.52.6
	windows_i686_msvc@0.53.1
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnu@0.53.1
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_gnullvm@0.53.1
	windows_x86_64_msvc@0.52.6
	windows_x86_64_msvc@0.53.1
	winnow@0.7.14
	wit-bindgen-core@0.51.0
	wit-bindgen-rust-macro@0.51.0
	wit-bindgen-rust@0.51.0
	wit-bindgen@0.51.0
	wit-component@0.244.0
	wit-parser@0.244.0
	zbus@5.14.0
	zbus_macros@5.14.0
	zbus_names@4.3.1
	zmij@1.0.21
	zvariant@5.10.0
	zvariant_derive@5.10.0
	zvariant_utils@3.3.0
"

inherit cargo systemd

DESCRIPTION="Terminal UI for managing AirPods on Linux over Bluetooth AACP"
HOMEPAGE="https://github.com/annoyedmilk/airpods-tui"
SRC_URI="
	https://github.com/annoyedmilk/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="GPL-3+"
# Dependent crate licenses
LICENSE+="
	BSD-2 MIT Unicode-3.0 ZLIB
	|| ( Apache-2.0 Boost-1.0 )
"
SLOT="0"
KEYWORDS="~amd64"
IUSE="systemd"

RDEPEND="
	net-wireless/bluez
	sys-apps/dbus
	media-libs/libpulse
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

src_install() {
	cargo_src_install

	if use systemd; then
		systemd_douserunit airpods-tui.service
	fi

	dodoc README.md
}

pkg_postinst() {
	elog "AirPods only open the AACP control channel (battery, noise mode,"
	elog "settings, ear detection) when BlueZ identifies itself as an Apple host."
	elog "Add this under [General] in /etc/bluetooth/main.conf:"
	elog
	elog "    DeviceID = bluetooth:004C:0000:0000"
	elog
	elog "then restart bluetooth, and forget + re-pair the AirPods if they were"
	elog "paired before the change (bluetoothctl remove <MAC>)."
	elog
	if use systemd; then
		elog "Enable the daemon with:"
		elog "    systemctl --user enable --now airpods-tui.service"
	else
		elog "The daemon is 'airpods-tui --daemon'. Without systemd, start it from"
		elog "your session, e.g. in Hyprland:  exec-once = airpods-tui --daemon"
	fi
}
