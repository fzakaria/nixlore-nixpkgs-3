From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: don't override pari
Date: Sun, 05 Aug 2018 13:04:57 +0000
Message-ID: <44501.c410519015@nixpkgs.nixlore.dev>
In-Reply-To: <44501@nixpkgs.nixlore.dev>
References: <44501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44501#issuecomment-410519015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44501&attempt_id=302be8e3-0861-4557-bb38-8d24c8087d81)

Attempted: sage

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w1yw5i94j45vv122m81c7nghzpv2x42v-sage-wrapper-8.3
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w1yw5i94j45vv122m81c7nghzpv2x42v-sage-wrapper-8.3/bin
patching script interpreter paths in /nix/store/w1yw5i94j45vv122m81c7nghzpv2x42v-sage-wrapper-8.3
checking for references to /build in /nix/store/w1yw5i94j45vv122m81c7nghzpv2x42v-sage-wrapper-8.3...
/nix/store/w1yw5i94j45vv122m81c7nghzpv2x42v-sage-wrapper-8.3
```
