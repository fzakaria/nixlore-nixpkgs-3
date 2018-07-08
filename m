From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: 4.2.13 -> 4.2.14
Date: Sun, 08 Jul 2018 08:32:46 +0000
Message-ID: <43198.c403272002@nixpkgs.nixlore.dev>
In-Reply-To: <43198@nixpkgs.nixlore.dev>
References: <43198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43198#issuecomment-403272002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43198&attempt_id=d1c9f381-4eff-414a-8320-20cc6798e472)

Attempted: hdf4

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/qgyycy7dhwvgdpanhicjqc4q4y7d5855-hdf-4.2.14': Directory not empty
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xh54ipwqday3c92fx5g42k4zikhwkfa9-hdf-4.2.14-bin/bin
patching script interpreter paths in /nix/store/xh54ipwqday3c92fx5g42k4zikhwkfa9-hdf-4.2.14-bin
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hyhwcyfnax5vi2s7wfldcv3sj1lawx6q-hdf-4.2.14-dev
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qgyycy7dhwvgdpanhicjqc4q4y7d5855-hdf-4.2.14/lib
patching script interpreter paths in /nix/store/qgyycy7dhwvgdpanhicjqc4q4y7d5855-hdf-4.2.14
/nix/store/xh54ipwqday3c92fx5g42k4zikhwkfa9-hdf-4.2.14-bin
```
