From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: 3.17.11 -> 3.18.3
Date: Sun, 29 Apr 2018 19:29:41 +0000
Message-ID: <39625.c385275236@nixpkgs.nixlore.dev>
In-Reply-To: <39625@nixpkgs.nixlore.dev>
References: <39625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39625#issuecomment-385275236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39625&attempt_id=c016b25e-7183-4001-a983-e5be0398732c)

Attempted: hplip

The following builds were skipped because they don't evaluate on x86_64-linux: hplipWithPlugin, hplipWithPlugin_3_16_11

Partial log (click to expand)
```
/nix/store/07rsrzbwk6n80r0ak0pnrwcicr47ixm4-hplip-3.18.3/share/hplip/testpage.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/07rsrzbwk6n80r0ak0pnrwcicr47ixm4-hplip-3.18.3/share/hplip/timedate.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/07rsrzbwk6n80r0ak0pnrwcicr47ixm4-hplip-3.18.3/share/hplip/toolbox.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/07rsrzbwk6n80r0ak0pnrwcicr47ixm4-hplip-3.18.3/share/hplip/uninstall.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/07rsrzbwk6n80r0ak0pnrwcicr47ixm4-hplip-3.18.3/share/hplip/unload.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/07rsrzbwk6n80r0ak0pnrwcicr47ixm4-hplip-3.18.3/share/hplip/upgrade.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/07rsrzbwk6n80r0ak0pnrwcicr47ixm4-hplip-3.18.3/share/hplip/wificonfig.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
checking for references to /build in /nix/store/07rsrzbwk6n80r0ak0pnrwcicr47ixm4-hplip-3.18.3...
postPatchMkspecs
/nix/store/07rsrzbwk6n80r0ak0pnrwcicr47ixm4-hplip-3.18.3
```
