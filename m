From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsebcli: clean up derivation
Date: Wed, 28 Feb 2018 04:47:55 +0000
Message-ID: <35380.c369120569@nixpkgs.nixlore.dev>
In-Reply-To: <35380@nixpkgs.nixlore.dev>
References: <35380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35380#issuecomment-369120569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35380&attempt_id=e9f35300-75ef-48ae-805f-29e3f305a29d)

Partial log (click to expand)
```
/build/awsebcli-3.12.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l98nd84061xi3vy7valw29631izm0jfj-awsebcli-3.12.3
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l98nd84061xi3vy7valw29631izm0jfj-awsebcli-3.12.3/lib  /nix/store/l98nd84061xi3vy7valw29631izm0jfj-awsebcli-3.12.3/bin
patching script interpreter paths in /nix/store/l98nd84061xi3vy7valw29631izm0jfj-awsebcli-3.12.3
checking for references to /build in /nix/store/l98nd84061xi3vy7valw29631izm0jfj-awsebcli-3.12.3...
wrapping `/nix/store/l98nd84061xi3vy7valw29631izm0jfj-awsebcli-3.12.3/bin/eb'...
wrapping `/nix/store/l98nd84061xi3vy7valw29631izm0jfj-awsebcli-3.12.3/bin/ebp'...
/nix/store/l98nd84061xi3vy7valw29631izm0jfj-awsebcli-3.12.3
```
