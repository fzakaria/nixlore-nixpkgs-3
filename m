From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot: 0.1.9 -> 0.2.0
Date: Wed, 04 Jul 2018 05:45:33 +0000
Message-ID: <42990.c402369829@nixpkgs.nixlore.dev>
In-Reply-To: <42990@nixpkgs.nixlore.dev>
References: <42990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42990#issuecomment-402369829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42990&attempt_id=3d78cf14-abb4-4774-933d-79fc851a51dd)

Attempted: libsForQt5.libopenshot

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1qlwd03ivmv502r28d5h8ngjd3cpxpd8-libopenshot-0.2.0
shrinking /nix/store/1qlwd03ivmv502r28d5h8ngjd3cpxpd8-libopenshot-0.2.0/lib/libopenshot.so.0.2.0
shrinking /nix/store/1qlwd03ivmv502r28d5h8ngjd3cpxpd8-libopenshot-0.2.0/lib/python3.6/site-packages/_openshot.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1qlwd03ivmv502r28d5h8ngjd3cpxpd8-libopenshot-0.2.0/lib
patching script interpreter paths in /nix/store/1qlwd03ivmv502r28d5h8ngjd3cpxpd8-libopenshot-0.2.0
checking for references to /build in /nix/store/1qlwd03ivmv502r28d5h8ngjd3cpxpd8-libopenshot-0.2.0...
postPatchMkspecs
/nix/store/1qlwd03ivmv502r28d5h8ngjd3cpxpd8-libopenshot-0.2.0
```
