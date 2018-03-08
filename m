From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmst: 2017.09.19 -> 2018.01.06
Date: Thu, 08 Mar 2018 15:23:32 +0000
Message-ID: <36501.c371519822@nixpkgs.nixlore.dev>
In-Reply-To: <36501@nixpkgs.nixlore.dev>
References: <36501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36501#issuecomment-371519822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36501&attempt_id=0bab7795-5546-41f4-92dd-594baa57264f)

Partial log (click to expand)
```
shrinking /nix/store/va2g67lavq3xhp2154dlgz95p4438ccx-cmst-2018.01.06/bin/cmst
shrinking /nix/store/va2g67lavq3xhp2154dlgz95p4438ccx-cmst-2018.01.06/lib/cmst/cmstroothelper
gzipping man pages under /nix/store/va2g67lavq3xhp2154dlgz95p4438ccx-cmst-2018.01.06/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/va2g67lavq3xhp2154dlgz95p4438ccx-cmst-2018.01.06/lib  /nix/store/va2g67lavq3xhp2154dlgz95p4438ccx-cmst-2018.01.06/bin 
patching script interpreter paths in /nix/store/va2g67lavq3xhp2154dlgz95p4438ccx-cmst-2018.01.06
checking for references to /tmp/nix-build-cmst-2018.01.06.drv-0 in /nix/store/va2g67lavq3xhp2154dlgz95p4438ccx-cmst-2018.01.06...
postPatchMkspecs
postPatchMkspecs
/nix/store/va2g67lavq3xhp2154dlgz95p4438ccx-cmst-2018.01.06
```
