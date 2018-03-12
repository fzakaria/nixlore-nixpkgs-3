From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: 3.17.10 -> 3.17.11
Date: Mon, 12 Mar 2018 20:00:53 +0000
Message-ID: <36877.c372443564@nixpkgs.nixlore.dev>
In-Reply-To: <36877@nixpkgs.nixlore.dev>
References: <36877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36877#issuecomment-372443564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36877&attempt_id=28aa09e6-cd98-4758-ba0b-25926a533827)

Attempted: hplip

Partial log (click to expand)
```
/nix/store/6im0n637qrvqbrq79359fa6z6wx8ii0n-hplip-3.17.11/share/hplip/upgrade.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/6im0n637qrvqbrq79359fa6z6wx8ii0n-hplip-3.17.11/share/hplip/devicesettings.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/6im0n637qrvqbrq79359fa6z6wx8ii0n-hplip-3.17.11/share/hplip/diagnose_queues.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/6im0n637qrvqbrq79359fa6z6wx8ii0n-hplip-3.17.11/share/hplip/makeuri.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/6im0n637qrvqbrq79359fa6z6wx8ii0n-hplip-3.17.11/share/hplip/faxsetup.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/6im0n637qrvqbrq79359fa6z6wx8ii0n-hplip-3.17.11/share/hplip/__init__.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/6im0n637qrvqbrq79359fa6z6wx8ii0n-hplip-3.17.11/lib/cups/backend/hpfax: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/6im0n637qrvqbrq79359fa6z6wx8ii0n-hplip-3.17.11/lib/cups/filter/pstotiff: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-hplip-3.17.11.drv-0 in /nix/store/6im0n637qrvqbrq79359fa6z6wx8ii0n-hplip-3.17.11...
/nix/store/6im0n637qrvqbrq79359fa6z6wx8ii0n-hplip-3.17.11
```
