From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apmplanner2: init at 2.0.26
Date: Sun, 19 Aug 2018 10:30:52 +0000
Message-ID: <45305.c414118360@nixpkgs.nixlore.dev>
In-Reply-To: <45305@nixpkgs.nixlore.dev>
References: <45305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45305#issuecomment-414118360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45305&attempt_id=3c6cead9-1dbc-48e7-89d9-c46f97d6ec11)

Attempted: apmplanner2

Partial log (click to expand)
```
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i2qnwvnbac52lfvsrq5frwhn98awg59j-apmplanner2-2.0.26/bin
patching script interpreter paths in /nix/store/i2qnwvnbac52lfvsrq5frwhn98awg59j-apmplanner2-2.0.26
/nix/store/i2qnwvnbac52lfvsrq5frwhn98awg59j-apmplanner2-2.0.26/share/APMPlanner2/files/flightgear/Aircraft/Rascal/Models/fix.sh: interpreter directive changed from " /bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/i2qnwvnbac52lfvsrq5frwhn98awg59j-apmplanner2-2.0.26/share/APMPlanner2/files/flightgear/Aircraft/Rascal110/Models/fix.sh: interpreter directive changed from " /bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/i2qnwvnbac52lfvsrq5frwhn98awg59j-apmplanner2-2.0.26/share/APMPlanner2/files/flightgear/Aircraft/arducopter/formatXml.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/i2qnwvnbac52lfvsrq5frwhn98awg59j-apmplanner2-2.0.26...
postPatchMkspecs
postPatchMkspecs
/nix/store/i2qnwvnbac52lfvsrq5frwhn98awg59j-apmplanner2-2.0.26
```
