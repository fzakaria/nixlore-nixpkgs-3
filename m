From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilspie2: 0.42 -> 0.43
Date: Mon, 26 Feb 2018 06:12:48 +0000
Message-ID: <35626.c368400977@nixpkgs.nixlore.dev>
In-Reply-To: <35626@nixpkgs.nixlore.dev>
References: <35626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35626#issuecomment-368400977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35626&attempt_id=4dfc2eb5-fe9c-448b-841c-d983cfd299d9)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2bw1nsnhxb296d0kn7xdq6dvkpanixcx-devilspie2-0.43
shrinking /nix/store/2bw1nsnhxb296d0kn7xdq6dvkpanixcx-devilspie2-0.43/bin/devilspie2
gzipping man pages under /nix/store/2bw1nsnhxb296d0kn7xdq6dvkpanixcx-devilspie2-0.43/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2bw1nsnhxb296d0kn7xdq6dvkpanixcx-devilspie2-0.43/bin 
patching script interpreter paths in /nix/store/2bw1nsnhxb296d0kn7xdq6dvkpanixcx-devilspie2-0.43
checking for references to /tmp/nix-build-devilspie2-0.43.drv-0 in /nix/store/2bw1nsnhxb296d0kn7xdq6dvkpanixcx-devilspie2-0.43...
/nix/store/2bw1nsnhxb296d0kn7xdq6dvkpanixcx-devilspie2-0.43
```
