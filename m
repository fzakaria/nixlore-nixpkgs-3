From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Wed, 19 Sep 2018 14:02:57 +0000
Message-ID: <46888.c422816078@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-422816078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46888&attempt_id=cfdfc0ca-ebd0-48cd-b119-60b4f2934680)

Attempted: llvm_7, clang_7

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i14816c5h5h6z4j8zxmxcjdcyxkkqjh4-clang-wrapper-7.0.0
patching script interpreter paths in /nix/store/i14816c5h5h6z4j8zxmxcjdcyxkkqjh4-clang-wrapper-7.0.0
checking for references to /build in /nix/store/i14816c5h5h6z4j8zxmxcjdcyxkkqjh4-clang-wrapper-7.0.0...
/nix/store/p2vfy0mp7l2nsmazhmm9rfq78wbqj8nr-llvm-7.0.0
/nix/store/i14816c5h5h6z4j8zxmxcjdcyxkkqjh4-clang-wrapper-7.0.0
```
