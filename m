From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.446 -> 0.10.471
Date: Thu, 29 Nov 2018 21:49:28 +0000
Message-ID: <51168.c443006062@nixpkgs.nixlore.dev>
In-Reply-To: <51168@nixpkgs.nixlore.dev>
References: <51168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51168#issuecomment-443006062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51168&attempt_id=342ab07b-30dc-4e44-97f7-a67f33934270)

Attempted: jackett

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wxk5vp3ffn4vspxkaw0m6x1xnaf0221y-jackett-0.10.471
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wxk5vp3ffn4vspxkaw0m6x1xnaf0221y-jackett-0.10.471/bin
patching script interpreter paths in /nix/store/wxk5vp3ffn4vspxkaw0m6x1xnaf0221y-jackett-0.10.471
/nix/store/wxk5vp3ffn4vspxkaw0m6x1xnaf0221y-jackett-0.10.471/share/jackett-0.10.471/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wxk5vp3ffn4vspxkaw0m6x1xnaf0221y-jackett-0.10.471...
/nix/store/wxk5vp3ffn4vspxkaw0m6x1xnaf0221y-jackett-0.10.471
```
