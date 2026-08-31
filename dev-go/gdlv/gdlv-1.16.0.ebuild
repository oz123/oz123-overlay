# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="A graphical frontend to Delve, a debugger for the Go programming language"
HOMEPAGE="https://github.com/aarzilli/gdlv"
SRC_URI="https://github.com/aarzilli/${PN}/archive/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3 MIT BSD BSD-2 MPL-2.0 Unlicense FTL"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	media-libs/mesa[opengl]
	x11-libs/libX11
"
DEPEND="${RDEPEND}"

src_compile() {
	go build -mod=vendor -o gdlv . || die
}

src_install() {
	dobin gdlv
	dodoc README.md
}
