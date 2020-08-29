From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Sat, 29 Aug 2020 06:19:16 +0000
Message-ID: <58962.c683244445@nixpkgs.nixlore.dev>
In-Reply-To: <58962@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#issuecomment-683244445
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien I've added these lines for `xterm`:
https://github.com/NixOS/nixpkgs/blob/ac3279e8979d4a954ac83866913f8e5c6e46c5e0/pkgs/development/tools/misc/edb/default.nix#L31-L32
I didn't want to use `${xterm}/bin/xterm` because that would make xterm a dependency of this package but the terminal program is optional and any terminal can be used, not just xterm.
