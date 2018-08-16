From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.77.0 -> 0.78.0
Date: Thu, 16 Aug 2018 07:37:18 +0000
Message-ID: <45089.c413454393@nixpkgs.nixlore.dev>
In-Reply-To: <45089@nixpkgs.nixlore.dev>
References: <45089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45089#issuecomment-413454393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45089&attempt_id=1e4d3482-0e26-4fc3-b6ea-581c90f19c28)

Attempted: flow

Partial log (click to expand)
```
cp _build/src/flow.native bin/flow
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/przl0fjhg7zmnkzs6ax6n2h4cmpmcc85-flow-0.78.0
shrinking /nix/store/przl0fjhg7zmnkzs6ax6n2h4cmpmcc85-flow-0.78.0/bin/flow
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/przl0fjhg7zmnkzs6ax6n2h4cmpmcc85-flow-0.78.0/bin
patching script interpreter paths in /nix/store/przl0fjhg7zmnkzs6ax6n2h4cmpmcc85-flow-0.78.0
checking for references to /build in /nix/store/przl0fjhg7zmnkzs6ax6n2h4cmpmcc85-flow-0.78.0...
/nix/store/przl0fjhg7zmnkzs6ax6n2h4cmpmcc85-flow-0.78.0
```
