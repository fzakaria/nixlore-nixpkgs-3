From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: better fix for aarch64 bug
Date: Tue, 08 May 2018 20:00:26 +0000
Message-ID: <40151.c387524277@nixpkgs.nixlore.dev>
In-Reply-To: <40151@nixpkgs.nixlore.dev>
References: <40151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40151#issuecomment-387524277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40151&attempt_id=afc3c782-0209-4551-8d7e-63826b1b7de4)

Attempted: sit

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sr66wmwzhbrlg8qgsajkh8ypljak54vc-sit-0.3.2
shrinking /nix/store/sr66wmwzhbrlg8qgsajkh8ypljak54vc-sit-0.3.2/bin/sit-web
shrinking /nix/store/sr66wmwzhbrlg8qgsajkh8ypljak54vc-sit-0.3.2/bin/sit
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sr66wmwzhbrlg8qgsajkh8ypljak54vc-sit-0.3.2/bin
patching script interpreter paths in /nix/store/sr66wmwzhbrlg8qgsajkh8ypljak54vc-sit-0.3.2
checking for references to /build in /nix/store/sr66wmwzhbrlg8qgsajkh8ypljak54vc-sit-0.3.2...
/nix/store/sr66wmwzhbrlg8qgsajkh8ypljak54vc-sit-0.3.2
```
