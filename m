From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-qt5 is not working with qt55 applications
Date: Fri, 20 May 2016 14:42:09 +0000
Message-ID: <15569.c220624749@nixpkgs.nixlore.dev>
In-Reply-To: <15569@nixpkgs.nixlore.dev>
References: <15569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15569#issuecomment-220624749
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to put fcitx-qt5 in qt5LibsFun and build the package with nix-build -A qt55.fcitx-qt5 but it failed with called without required argument ‘extra-cmake-modules’, is something missing?

I didn't realize `fcitx-qt5` depended on KDE 5 as well as Qt 5. In that case, there is no way to have multiple versions of `fcitx-qt5`.
