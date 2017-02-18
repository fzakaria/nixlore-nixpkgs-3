From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kbuild incompatible with "nix-shell -p qt5.full"
Date: Sat, 18 Feb 2017 20:53:55 +0000
Message-ID: <22945.c280874213@nixpkgs.nixlore.dev>
In-Reply-To: <22945@nixpkgs.nixlore.dev>
References: <22945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22945#issuecomment-280874213
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is a problem with the pkgconfig file we ship with Qt.
