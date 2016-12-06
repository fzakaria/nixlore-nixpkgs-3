From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpciaccess: support macOS
Date: Tue, 06 Dec 2016 21:41:30 +0000
Message-ID: <20939.c265281403@nixpkgs.nixlore.dev>
In-Reply-To: <20939@nixpkgs.nixlore.dev>
References: <20939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20939#issuecomment-265281403
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, my fault. Building with `./configure --disable-dependency-tracking --enable-quartz --with-systemduserunitdir=no --disable-gui` works great!

Also, you need to set `$ACLOCAL_PATH` to `/Users/name/.nix-profile/share/aclocal`
