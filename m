From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: init at 2.7.9
Date: Wed, 10 Oct 2018 15:44:35 +0000
Message-ID: <47893.c428624083@nixpkgs.nixlore.dev>
In-Reply-To: <47893@nixpkgs.nixlore.dev>
References: <47893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47893#issuecomment-428624083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47893&attempt_id=f2d57f63-ca53-47b5-826a-74dbb840764c)

Attempted: luigi

Partial log (click to expand)
```
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ik73wmif5svhb2cbv79g1kqaky7lsx8y-luigi-2.7.9/lib  /nix/store/ik73wmif5svhb2cbv79g1kqaky7lsx8y-luigi-2.7.9/bin
patching script interpreter paths in /nix/store/ik73wmif5svhb2cbv79g1kqaky7lsx8y-luigi-2.7.9
/nix/store/n698z0pvmzdzxc166ly7sf2afa5piyyy-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/ik73wmif5svhb2cbv79g1kqaky7lsx8y-luigi-2.7.9...
wrapping `/nix/store/ik73wmif5svhb2cbv79g1kqaky7lsx8y-luigi-2.7.9/bin/luigi'...
wrapping `/nix/store/ik73wmif5svhb2cbv79g1kqaky7lsx8y-luigi-2.7.9/bin/luigi-grep'...
wrapping `/nix/store/ik73wmif5svhb2cbv79g1kqaky7lsx8y-luigi-2.7.9/bin/luigi-deps'...
wrapping `/nix/store/ik73wmif5svhb2cbv79g1kqaky7lsx8y-luigi-2.7.9/bin/luigid'...
wrapping `/nix/store/ik73wmif5svhb2cbv79g1kqaky7lsx8y-luigi-2.7.9/bin/luigi-deps-tree'...
```
