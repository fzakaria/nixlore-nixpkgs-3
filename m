From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: 2.6 -> 2.6.1
Date: Fri, 17 Aug 2018 05:05:29 +0000
Message-ID: <45184.c413758664@nixpkgs.nixlore.dev>
In-Reply-To: <45184@nixpkgs.nixlore.dev>
References: <45184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45184#issuecomment-413758664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45184&attempt_id=fee69bb2-ebdb-4077-8b61-6466ebba03e7)

Attempted: mnemosyne

Partial log (click to expand)
```
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/z6xdvpp1iz9ighsgcmxpzichyyw2xinq-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/lpams3rakqnb99g31xbl4mcmk2gl02j7-python3.6-PyQt-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l55inh6g023j49yivglm4zmhsslhaxi7-mnemosyne-2.6.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/l55inh6g023j49yivglm4zmhsslhaxi7-mnemosyne-2.6.1.drv' failed
```
