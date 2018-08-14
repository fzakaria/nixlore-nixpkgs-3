From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfan: Add darwin support
Date: Tue, 14 Aug 2018 08:20:44 +0000
Message-ID: <45008.c412793157@nixpkgs.nixlore.dev>
In-Reply-To: <45008@nixpkgs.nixlore.dev>
References: <45008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45008#issuecomment-412793157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45008&attempt_id=5561ffe3-a96e-46b4-b783-ca2f7696d1ee)

Attempted: gfan

Partial log (click to expand)
```
ln -s gfan gfan_doesidealcontain
ln -s gfan gfan_buchberger
ln -s gfan gfan_bases
ln -s gfan gfan_list
ln -s gfan gfan_version
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vnyyqq35vn0rhz1xjnp1s69ln27qc728-gfan-0.6.2/bin
patching script interpreter paths in /nix/store/vnyyqq35vn0rhz1xjnp1s69ln27qc728-gfan-0.6.2
/nix/store/vnyyqq35vn0rhz1xjnp1s69ln27qc728-gfan-0.6.2
```
