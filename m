From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.23.0 -> 0.24.0
Date: Thu, 12 Jul 2018 07:11:09 +0000
Message-ID: <43392.c404412427@nixpkgs.nixlore.dev>
In-Reply-To: <43392@nixpkgs.nixlore.dev>
References: <43392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43392#issuecomment-404412427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43392&attempt_id=025890fd-c7eb-4e75-af90-d4da148f5232)

Attempted: ponyc, pony-stable

Partial log (click to expand)
```
Linking build/release/stable
installing
mkdir -p /nix/store/p3z4hksm2splivv0lssaklcg9vxn04ag-pony-stable-0.1.4/bin
cp build/release/stable /nix/store/p3z4hksm2splivv0lssaklcg9vxn04ag-pony-stable-0.1.4/bin
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p3z4hksm2splivv0lssaklcg9vxn04ag-pony-stable-0.1.4/bin
patching script interpreter paths in /nix/store/p3z4hksm2splivv0lssaklcg9vxn04ag-pony-stable-0.1.4
/nix/store/5sa2df3f8x5n2n4r9fvncaiybqfn2ysb-ponyc-0.24.0
/nix/store/p3z4hksm2splivv0lssaklcg9vxn04ag-pony-stable-0.1.4
```
