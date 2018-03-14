From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: 2.26.1 -> 2.28.1
Date: Wed, 14 Mar 2018 07:13:28 +0000
Message-ID: <36960.c372925805@nixpkgs.nixlore.dev>
In-Reply-To: <36960@nixpkgs.nixlore.dev>
References: <36960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36960#issuecomment-372925805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36960&attempt_id=7fbdb5ed-9897-4210-927a-7af3c5e40a4f)

Attempted: atk

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6jjfi9fnsf0laz2zzsmlg3fg5nl8yczj-atk-2.28.1/lib
patching script interpreter paths in /nix/store/6jjfi9fnsf0laz2zzsmlg3fg5nl8yczj-atk-2.28.1
checking for references to /build in /nix/store/6jjfi9fnsf0laz2zzsmlg3fg5nl8yczj-atk-2.28.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/n2ygshbmgcbdvlbdqw7c33nrz5cm675x-atk-2.28.1-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n2ygshbmgcbdvlbdqw7c33nrz5cm675x-atk-2.28.1-dev/lib
patching script interpreter paths in /nix/store/n2ygshbmgcbdvlbdqw7c33nrz5cm675x-atk-2.28.1-dev
checking for references to /build in /nix/store/n2ygshbmgcbdvlbdqw7c33nrz5cm675x-atk-2.28.1-dev...
/nix/store/6jjfi9fnsf0laz2zzsmlg3fg5nl8yczj-atk-2.28.1
```
