From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install xonsh modules
Date: Mon, 16 Nov 2020 20:18:40 +0000
Message-ID: <75786.c728301040@nixpkgs.nixlore.dev>
In-Reply-To: <75786@nixpkgs.nixlore.dev>
References: <75786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75786#issuecomment-728301040
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually use this mach-nix overlay: https://github.com/shadowrylander/shadowrylander/blob/system/etc/nixos/shared/global/_overlays/xonsh.nix 

Unfortunately at the moment, there seems to be an infinite recursion error with the `newPkgs` statement; it works when using a flake, however!
