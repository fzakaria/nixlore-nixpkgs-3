From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chessx: 1.4.0 -> 1.4.6
Date: Thu, 08 Mar 2018 15:51:08 +0000
Message-ID: <36498.c371528844@nixpkgs.nixlore.dev>
In-Reply-To: <36498@nixpkgs.nixlore.dev>
References: <36498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36498#issuecomment-371528844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36498&attempt_id=ce53e656-b3b4-4c5d-a9eb-168821b3370e)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9cv1znh739dblr4avnhnp463v77yq9by-chessx-1.4.6
shrinking /nix/store/9cv1znh739dblr4avnhnp463v77yq9by-chessx-1.4.6/bin/chessx
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9cv1znh739dblr4avnhnp463v77yq9by-chessx-1.4.6/bin 
patching script interpreter paths in /nix/store/9cv1znh739dblr4avnhnp463v77yq9by-chessx-1.4.6
checking for references to /tmp/nix-build-chessx-1.4.6.drv-0 in /nix/store/9cv1znh739dblr4avnhnp463v77yq9by-chessx-1.4.6...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/9cv1znh739dblr4avnhnp463v77yq9by-chessx-1.4.6
```
