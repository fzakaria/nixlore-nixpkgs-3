From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nms: init at 0.3.3
Date: Thu, 17 May 2018 22:58:12 +0000
Message-ID: <40707.c390039251@nixpkgs.nixlore.dev>
In-Reply-To: <40707@nixpkgs.nixlore.dev>
References: <40707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40707#issuecomment-390039251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40707&attempt_id=59149731-d455-4e56-96f0-eaf78670c490)

Attempted: nms

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mp7d9r5v7yfnj78jyxw7lqacw5dbrb0z-nms-0.3.3
shrinking /nix/store/mp7d9r5v7yfnj78jyxw7lqacw5dbrb0z-nms-0.3.3/bin/sneakers
shrinking /nix/store/mp7d9r5v7yfnj78jyxw7lqacw5dbrb0z-nms-0.3.3/bin/nms
gzipping man pages under /nix/store/mp7d9r5v7yfnj78jyxw7lqacw5dbrb0z-nms-0.3.3/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mp7d9r5v7yfnj78jyxw7lqacw5dbrb0z-nms-0.3.3/bin
patching script interpreter paths in /nix/store/mp7d9r5v7yfnj78jyxw7lqacw5dbrb0z-nms-0.3.3
checking for references to /build in /nix/store/mp7d9r5v7yfnj78jyxw7lqacw5dbrb0z-nms-0.3.3...
/nix/store/mp7d9r5v7yfnj78jyxw7lqacw5dbrb0z-nms-0.3.3
```
