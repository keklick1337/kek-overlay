# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit optfeature xdg

DESCRIPTION="Disposable, isolated Tor Browser sessions in Docker"
HOMEPAGE="https://github.com/keklick1337/docker-tor-browser"

if [[ ${PV} == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/keklick1337/${PN}.git"
else
	SRC_URI="https://github.com/keklick1337/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64 ~arm64"
fi

LICENSE="MIT"
SLOT="0"
# The tests start containers.
RESTRICT="test"

RDEPEND="
	app-containers/docker
	app-containers/docker-buildx
	app-containers/docker-cli
	app-shells/bash
	sys-apps/coreutils
"

src_install() {
	emake DESTDIR="${D}" PREFIX="${EPREFIX}/usr" install
	einstalldocs
}

pkg_postinst() {
	xdg_pkg_postinst

	elog "Docker has to be running, and your user has to be in the docker group:"
	elog "  usermod -aG docker <user>"
	elog "The image is built on the first start, which takes a few minutes."

	optfeature "desktop notifications when started from a menu" x11-libs/libnotify
}
