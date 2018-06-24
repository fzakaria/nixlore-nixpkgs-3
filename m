From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlibm: 0.5.5 -> 0.6.0
Date: Sun, 24 Jun 2018 02:01:30 +0000
Message-ID: <42471.c399723203@nixpkgs.nixlore.dev>
In-Reply-To: <42471@nixpkgs.nixlore.dev>
References: <42471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42471#issuecomment-399723203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42471&attempt_id=727c9920-fd8a-46c8-9cb6-3e92be3ab7c6)

Attempted: openlibm

Partial log (click to expand)
```
mkdir -p /nix/store/lcn0czpnz6f12ryy6l7z1wy0ngrb0ckv-openlibm-0.6.0/lib/pkgconfig
cp -RpP -f openlibm.pc /nix/store/lcn0czpnz6f12ryy6l7z1wy0ngrb0ckv-openlibm-0.6.0/lib/pkgconfig/
mkdir -p /nix/store/lcn0czpnz6f12ryy6l7z1wy0ngrb0ckv-openlibm-0.6.0/include/openlibm
cp -RpP -f include/*.h /nix/store/lcn0czpnz6f12ryy6l7z1wy0ngrb0ckv-openlibm-0.6.0/include/openlibm
cp -RpP -f src/*.h /nix/store/lcn0czpnz6f12ryy6l7z1wy0ngrb0ckv-openlibm-0.6.0/include/openlibm
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lcn0czpnz6f12ryy6l7z1wy0ngrb0ckv-openlibm-0.6.0/lib
patching script interpreter paths in /nix/store/lcn0czpnz6f12ryy6l7z1wy0ngrb0ckv-openlibm-0.6.0
/nix/store/lcn0czpnz6f12ryy6l7z1wy0ngrb0ckv-openlibm-0.6.0
```
