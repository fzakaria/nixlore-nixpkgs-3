From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: Darwin support, fix dependencies and installed outputs
Date: Sat, 18 Aug 2018 18:20:44 +0000
Message-ID: <45300.c414077145@nixpkgs.nixlore.dev>
In-Reply-To: <45300@nixpkgs.nixlore.dev>
References: <45300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45300#issuecomment-414077145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45300&attempt_id=a0346f92-35a5-48fb-b029-8c4e45581870)

Attempted: quaternion

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bcrgc3q49dvjbjsaqa5wlip4v4xjxi3a-quaternion-0.0.9.2
shrinking /nix/store/bcrgc3q49dvjbjsaqa5wlip4v4xjxi3a-quaternion-0.0.9.2/bin/quaternion
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bcrgc3q49dvjbjsaqa5wlip4v4xjxi3a-quaternion-0.0.9.2/bin
patching script interpreter paths in /nix/store/bcrgc3q49dvjbjsaqa5wlip4v4xjxi3a-quaternion-0.0.9.2
checking for references to /build in /nix/store/bcrgc3q49dvjbjsaqa5wlip4v4xjxi3a-quaternion-0.0.9.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/bcrgc3q49dvjbjsaqa5wlip4v4xjxi3a-quaternion-0.0.9.2
```
