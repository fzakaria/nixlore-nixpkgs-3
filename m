From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Tue, 28 Aug 2018 14:19:27 +0000
Message-ID: <45708.c416602774@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-416602774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45708&attempt_id=8ca5b398-ac7c-41f7-a757-3bc5610d9034)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mxpqm4gwgngc15y9cilgi0652rygq7m3-boehm-gc-7.6.8-dev
patching script interpreter paths in /nix/store/mxpqm4gwgngc15y9cilgi0652rygq7m3-boehm-gc-7.6.8-dev
checking for references to /build in /nix/store/mxpqm4gwgngc15y9cilgi0652rygq7m3-boehm-gc-7.6.8-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/wlfqapgb9c4lx8q6rwcm168n7n6r8y0j-boehm-gc-7.6.8-doc
patching script interpreter paths in /nix/store/wlfqapgb9c4lx8q6rwcm168n7n6r8y0j-boehm-gc-7.6.8-doc
checking for references to /build in /nix/store/wlfqapgb9c4lx8q6rwcm168n7n6r8y0j-boehm-gc-7.6.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/afgxl34j67sqagfz2pfhy3kigp3zmi0y-boehm-gc-7.6.8-debug
patching script interpreter paths in /nix/store/afgxl34j67sqagfz2pfhy3kigp3zmi0y-boehm-gc-7.6.8-debug
checking for references to /build in /nix/store/afgxl34j67sqagfz2pfhy3kigp3zmi0y-boehm-gc-7.6.8-debug...
/nix/store/j6yhgmdlbjvrzxvfkwilkkjyqrxs29rq-boehm-gc-7.6.8
```
