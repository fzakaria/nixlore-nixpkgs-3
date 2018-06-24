From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: 1.6.7 -> 1.6.8
Date: Sun, 24 Jun 2018 02:40:55 +0000
Message-ID: <42472.c399724475@nixpkgs.nixlore.dev>
In-Reply-To: <42472@nixpkgs.nixlore.dev>
References: <42472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42472#issuecomment-399724475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42472&attempt_id=3f4277c3-490b-4316-a292-7ca45f0c5a46)

Attempted: openfst

Partial log (click to expand)
```
shrinking /nix/store/wsx1ziwkccvj1mk0b647cc0syfkzpinf-openfst-1.6.8/bin/fstcompose
shrinking /nix/store/wsx1ziwkccvj1mk0b647cc0syfkzpinf-openfst-1.6.8/bin/fstdifference
shrinking /nix/store/wsx1ziwkccvj1mk0b647cc0syfkzpinf-openfst-1.6.8/bin/fstrelabel
shrinking /nix/store/wsx1ziwkccvj1mk0b647cc0syfkzpinf-openfst-1.6.8/lib/libfst.so.11.0.0
shrinking /nix/store/wsx1ziwkccvj1mk0b647cc0syfkzpinf-openfst-1.6.8/lib/libfstscript.so.10.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wsx1ziwkccvj1mk0b647cc0syfkzpinf-openfst-1.6.8/lib  /nix/store/wsx1ziwkccvj1mk0b647cc0syfkzpinf-openfst-1.6.8/bin
patching script interpreter paths in /nix/store/wsx1ziwkccvj1mk0b647cc0syfkzpinf-openfst-1.6.8
checking for references to /build in /nix/store/wsx1ziwkccvj1mk0b647cc0syfkzpinf-openfst-1.6.8...
/nix/store/wsx1ziwkccvj1mk0b647cc0syfkzpinf-openfst-1.6.8
```
