From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: bugfix updates
Date: Sat, 04 Aug 2018 18:21:36 +0000
Message-ID: <44466.c410468236@nixpkgs.nixlore.dev>
In-Reply-To: <44466@nixpkgs.nixlore.dev>
References: <44466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44466#issuecomment-410468236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44466&attempt_id=dd94ca43-614f-4c22-b83b-833f6a0c166e)

Attempted: exiv2

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wr9bifs9p3chc84b1f6vmdpr10avanxz-exiv2-0.26.2018.06.09/lib  /nix/store/wr9bifs9p3chc84b1f6vmdpr10avanxz-exiv2-0.26.2018.06.09/bin
patching script interpreter paths in /nix/store/wr9bifs9p3chc84b1f6vmdpr10avanxz-exiv2-0.26.2018.06.09
checking for references to /build in /nix/store/wr9bifs9p3chc84b1f6vmdpr10avanxz-exiv2-0.26.2018.06.09...
shrinking RPATHs of ELF executables and libraries in /nix/store/fzv7la79b7yly74c87j9fgf57879ayn7-exiv2-0.26.2018.06.09-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fzv7la79b7yly74c87j9fgf57879ayn7-exiv2-0.26.2018.06.09-dev/lib
patching script interpreter paths in /nix/store/fzv7la79b7yly74c87j9fgf57879ayn7-exiv2-0.26.2018.06.09-dev
checking for references to /build in /nix/store/fzv7la79b7yly74c87j9fgf57879ayn7-exiv2-0.26.2018.06.09-dev...
/nix/store/wr9bifs9p3chc84b1f6vmdpr10avanxz-exiv2-0.26.2018.06.09
```
