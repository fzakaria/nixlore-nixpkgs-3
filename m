From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantailor-advanced: 1.0.12 -> 1.0.14
Date: Tue, 10 Apr 2018 19:02:58 +0000
Message-ID: <38697.c380212485@nixpkgs.nixlore.dev>
In-Reply-To: <38697@nixpkgs.nixlore.dev>
References: <38697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38697#issuecomment-380212485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38697&attempt_id=81aca1ba-a26f-4189-b326-f79ea236096a)

Attempted: scantailor-advanced

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9nx3sr9jf5vymg71zi0rxrcgv2wydbv2-scantailor-advanced-1.0.14
shrinking /nix/store/9nx3sr9jf5vymg71zi0rxrcgv2wydbv2-scantailor-advanced-1.0.14/bin/scantailor
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9nx3sr9jf5vymg71zi0rxrcgv2wydbv2-scantailor-advanced-1.0.14/bin
patching script interpreter paths in /nix/store/9nx3sr9jf5vymg71zi0rxrcgv2wydbv2-scantailor-advanced-1.0.14
checking for references to /build in /nix/store/9nx3sr9jf5vymg71zi0rxrcgv2wydbv2-scantailor-advanced-1.0.14...
postPatchMkspecs
postPatchMkspecs
/nix/store/9nx3sr9jf5vymg71zi0rxrcgv2wydbv2-scantailor-advanced-1.0.14
```
