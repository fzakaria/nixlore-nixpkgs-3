From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gsd: init at 1.5.2
Date: Sat, 13 Oct 2018 06:48:52 +0000
Message-ID: <48142.c429516556@nixpkgs.nixlore.dev>
In-Reply-To: <48142@nixpkgs.nixlore.dev>
References: <48142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48142#issuecomment-429516556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48142&attempt_id=8a06b062-d153-4351-8b19-b886dcc0cfa5)

Attempted: pythonPackages.gsd

Partial log (click to expand)
```
Successfully installed gsd-1.5.2
/build/gsd-1.5.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2l848ngkichqnxp940hcq2sszxmgmp37-python2.7-gsd-1.5.2
shrinking /nix/store/2l848ngkichqnxp940hcq2sszxmgmp37-python2.7-gsd-1.5.2/lib/python2.7/site-packages/gsd/fl.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2l848ngkichqnxp940hcq2sszxmgmp37-python2.7-gsd-1.5.2/lib
patching script interpreter paths in /nix/store/2l848ngkichqnxp940hcq2sszxmgmp37-python2.7-gsd-1.5.2
checking for references to /build in /nix/store/2l848ngkichqnxp940hcq2sszxmgmp37-python2.7-gsd-1.5.2...
/nix/store/2l848ngkichqnxp940hcq2sszxmgmp37-python2.7-gsd-1.5.2
```
