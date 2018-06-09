From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: file 5.33 confuses ELF shared libraries as executables [was: patchelf: cannot find section .interp on Citrix Receiver after some upgrades]
Date: Sat, 09 Jun 2018 14:16:33 +0000
Message-ID: <41729.c395972585@nixpkgs.nixlore.dev>
In-Reply-To: <41729@nixpkgs.nixlore.dev>
References: <41729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41729#issuecomment-395972585
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pshendry you'll probably have this issue given https://github.com/NixOS/nixpkgs/blob/b45ef79b74d267891a11c1775a473c610ecebe78/pkgs/games/terraria-server/default.nix#L22
