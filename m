From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine is not being built with proprietary codecs
Date: Tue, 24 Apr 2018 17:39:55 +0000
Message-ID: <36729.c384018592@nixpkgs.nixlore.dev>
In-Reply-To: <36729@nixpkgs.nixlore.dev>
References: <36729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36729#issuecomment-384018592
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC most distributions do that combined with using system-ffmpeg.

Examples:

- [Debian](https://salsa.debian.org/qt-kde-team/qt/qtwebengine/blob/master/debian/rules#L35-36)
- [Archlinux](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/qt5-webengine#n51)
