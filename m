From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] move texstudio from qt4 to qt5
Date: Mon, 12 Feb 2018 14:59:25 +0000
Message-ID: <34794.c364947555@nixpkgs.nixlore.dev>
In-Reply-To: <34794@nixpkgs.nixlore.dev>
References: <34794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34794#issuecomment-364947555
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to disable that warning, but I kind of doubt that did anything, because qmake is being qmake. So if it doesn't compile, I'll set supported platforms to "x86_64-linux" and remove the NIX_COMPILE_CFLAGS thing again.
