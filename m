From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.0 -> 1.5.2
Date: Fri, 09 Mar 2018 21:59:49 +0000
Message-ID: <36697.c371957226@nixpkgs.nixlore.dev>
In-Reply-To: <36697@nixpkgs.nixlore.dev>
References: <36697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36697#issuecomment-371957226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36697&attempt_id=197080bb-b390-43b4-a17e-d3659847b4e0)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/s02mpddajsz1q5h5r8mvmyd31np2ha26-syncplay-1.5.2/lib  /nix/store/s02mpddajsz1q5h5r8mvmyd31np2ha26-syncplay-1.5.2/bin 
patching script interpreter paths in /nix/store/s02mpddajsz1q5h5r8mvmyd31np2ha26-syncplay-1.5.2
/nix/store/s02mpddajsz1q5h5r8mvmyd31np2ha26-syncplay-1.5.2/lib/syncplay/syncplayServer.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python2"
/nix/store/s02mpddajsz1q5h5r8mvmyd31np2ha26-syncplay-1.5.2/lib/syncplay/syncplayClient.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python2"
/nix/store/s02mpddajsz1q5h5r8mvmyd31np2ha26-syncplay-1.5.2/bin/syncplay: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python2"
/nix/store/s02mpddajsz1q5h5r8mvmyd31np2ha26-syncplay-1.5.2/bin/syncplay-server: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python2"
checking for references to /tmp/nix-build-syncplay-1.5.2.drv-0 in /nix/store/s02mpddajsz1q5h5r8mvmyd31np2ha26-syncplay-1.5.2...
wrapping `/nix/store/s02mpddajsz1q5h5r8mvmyd31np2ha26-syncplay-1.5.2/bin/syncplay'...
wrapping `/nix/store/s02mpddajsz1q5h5r8mvmyd31np2ha26-syncplay-1.5.2/bin/syncplay-server'...
/nix/store/s02mpddajsz1q5h5r8mvmyd31np2ha26-syncplay-1.5.2
```
