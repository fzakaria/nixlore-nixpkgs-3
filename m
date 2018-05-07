From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldb: 1.1.31 -> 1.3.3
Date: Mon, 07 May 2018 10:02:30 +0000
Message-ID: <40096.c387018904@nixpkgs.nixlore.dev>
In-Reply-To: <40096@nixpkgs.nixlore.dev>
References: <40096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40096#issuecomment-387018904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40096&attempt_id=017c22ac-321a-4aa4-bfa9-2d6e865f19c5)

Attempted: ldb

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mffzix64mb7vjl2kandfj05n4lz0k8fy-ldb-1.3.3/bin  /nix/store/mffzix64mb7vjl2kandfj05n4lz0k8fy-ldb-1.3.3/lib  /nix/store/mffzix64mb7vjl2kandfj05n4lz0k8fy-ldb-1.3.3/modules
patching script interpreter paths in /nix/store/mffzix64mb7vjl2kandfj05n4lz0k8fy-ldb-1.3.3
checking for references to /build in /nix/store/mffzix64mb7vjl2kandfj05n4lz0k8fy-ldb-1.3.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/5n7skp44affk3wkbblmwanrm73xkry31-ldb-1.3.3-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5n7skp44affk3wkbblmwanrm73xkry31-ldb-1.3.3-dev/lib
patching script interpreter paths in /nix/store/5n7skp44affk3wkbblmwanrm73xkry31-ldb-1.3.3-dev
checking for references to /build in /nix/store/5n7skp44affk3wkbblmwanrm73xkry31-ldb-1.3.3-dev...
/nix/store/mffzix64mb7vjl2kandfj05n4lz0k8fy-ldb-1.3.3
```
