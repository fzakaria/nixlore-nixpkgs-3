From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: init at 0.12.1
Date: Thu, 12 Jul 2018 16:06:23 +0000
Message-ID: <42871.c404564832@nixpkgs.nixlore.dev>
In-Reply-To: <42871@nixpkgs.nixlore.dev>
References: <42871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42871#issuecomment-404564832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42871&attempt_id=a43c7ed4-d481-4343-ae43-5dd393da37f8)

Attempted: ocserv

Partial log (click to expand)
```
shrinking /nix/store/aczjjqxmvz6r7b9ba51xld20v9llz304-ocserv-0.12.1/bin/occtl
shrinking /nix/store/aczjjqxmvz6r7b9ba51xld20v9llz304-ocserv-0.12.1/sbin/ocserv
gzipping man pages under /nix/store/aczjjqxmvz6r7b9ba51xld20v9llz304-ocserv-0.12.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aczjjqxmvz6r7b9ba51xld20v9llz304-ocserv-0.12.1/bin  /nix/store/aczjjqxmvz6r7b9ba51xld20v9llz304-ocserv-0.12.1/sbin 
patching script interpreter paths in /nix/store/aczjjqxmvz6r7b9ba51xld20v9llz304-ocserv-0.12.1
/nix/store/aczjjqxmvz6r7b9ba51xld20v9llz304-ocserv-0.12.1/bin/ocserv-fw: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-ocserv-0.12.1.drv-0 in /nix/store/aczjjqxmvz6r7b9ba51xld20v9llz304-ocserv-0.12.1...
moving /nix/store/aczjjqxmvz6r7b9ba51xld20v9llz304-ocserv-0.12.1/sbin/* to /nix/store/aczjjqxmvz6r7b9ba51xld20v9llz304-ocserv-0.12.1/bin
/nix/store/aczjjqxmvz6r7b9ba51xld20v9llz304-ocserv-0.12.1
```
