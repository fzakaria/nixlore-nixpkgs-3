From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apmplanner2: init at 2.0.26
Date: Sun, 19 Aug 2018 10:34:02 +0000
Message-ID: <45305.c414118539@nixpkgs.nixlore.dev>
In-Reply-To: <45305@nixpkgs.nixlore.dev>
References: <45305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45305#issuecomment-414118539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45305&attempt_id=c3db4714-b864-4ed2-b7b5-f6e9557e1aea)

Attempted: apmplanner2

Partial log (click to expand)
```
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0fvamg1yxlbsq6qlicpygjhdwrqdzcqx-apmplanner2-2.0.26/bin
patching script interpreter paths in /nix/store/0fvamg1yxlbsq6qlicpygjhdwrqdzcqx-apmplanner2-2.0.26
/nix/store/0fvamg1yxlbsq6qlicpygjhdwrqdzcqx-apmplanner2-2.0.26/share/APMPlanner2/files/flightgear/Aircraft/Rascal110/Models/fix.sh: interpreter directive changed from " /bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/0fvamg1yxlbsq6qlicpygjhdwrqdzcqx-apmplanner2-2.0.26/share/APMPlanner2/files/flightgear/Aircraft/arducopter/formatXml.sh: interpreter directive changed from "/bin/bash" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash"
/nix/store/0fvamg1yxlbsq6qlicpygjhdwrqdzcqx-apmplanner2-2.0.26/share/APMPlanner2/files/flightgear/Aircraft/Rascal/Models/fix.sh: interpreter directive changed from " /bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0fvamg1yxlbsq6qlicpygjhdwrqdzcqx-apmplanner2-2.0.26...
postPatchMkspecs
postPatchMkspecs
/nix/store/0fvamg1yxlbsq6qlicpygjhdwrqdzcqx-apmplanner2-2.0.26
```
