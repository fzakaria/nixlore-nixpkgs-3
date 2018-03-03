From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashd: 12.1.3 -> 12.2.3
Date: Sat, 03 Mar 2018 17:11:54 +0000
Message-ID: <36253.c370163646@nixpkgs.nixlore.dev>
In-Reply-To: <36253@nixpkgs.nixlore.dev>
References: <36253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36253#issuecomment-370163646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36253&attempt_id=3cc6dd87-a6bf-4e0e-a27c-dbbac8de891e)

Partial log (click to expand)
```
shrinking /nix/store/1plddy7v2j0s7d4pcxcjylymdxnvwhpy-dashpay-0.12.2.3/bin/dash-cli
shrinking /nix/store/1plddy7v2j0s7d4pcxcjylymdxnvwhpy-dashpay-0.12.2.3/bin/dashd
shrinking /nix/store/1plddy7v2j0s7d4pcxcjylymdxnvwhpy-dashpay-0.12.2.3/bin/bench_dash
shrinking /nix/store/1plddy7v2j0s7d4pcxcjylymdxnvwhpy-dashpay-0.12.2.3/bin/dash-tx
shrinking /nix/store/1plddy7v2j0s7d4pcxcjylymdxnvwhpy-dashpay-0.12.2.3/lib/libdashconsensus.so.0.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1plddy7v2j0s7d4pcxcjylymdxnvwhpy-dashpay-0.12.2.3/lib  /nix/store/1plddy7v2j0s7d4pcxcjylymdxnvwhpy-dashpay-0.12.2.3/bin 
patching script interpreter paths in /nix/store/1plddy7v2j0s7d4pcxcjylymdxnvwhpy-dashpay-0.12.2.3
checking for references to /tmp/nix-build-dashpay-0.12.2.3.drv-0 in /nix/store/1plddy7v2j0s7d4pcxcjylymdxnvwhpy-dashpay-0.12.2.3...
/nix/store/1plddy7v2j0s7d4pcxcjylymdxnvwhpy-dashpay-0.12.2.3
```
