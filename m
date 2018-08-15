From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.multiprocess: 0.70.4 -> 0.70.6.1
Date: Wed, 15 Aug 2018 09:04:15 +0000
Message-ID: <45047.c413138297@nixpkgs.nixlore.dev>
In-Reply-To: <45047@nixpkgs.nixlore.dev>
References: <45047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45047#issuecomment-413138297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45047&attempt_id=1a0dbbbe-32fa-4f13-bee9-725a5fa45b24)

Attempted: python36Packages.pathos, python27Packages.pathos

Partial log (click to expand)
```
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f43xrvdwyha1slgchsdv8xsai4aa7fr8-python3.6-pathos-0.2.0/lib  /nix/store/f43xrvdwyha1slgchsdv8xsai4aa7fr8-python3.6-pathos-0.2.0/bin
wrapping `/nix/store/b6jxblysm5r8dprp1fpdah748bw5rvgh-python2.7-pathos-0.2.0/bin/pathos_tunnel.py'...
patching script interpreter paths in /nix/store/f43xrvdwyha1slgchsdv8xsai4aa7fr8-python3.6-pathos-0.2.0
/nix/store/f43xrvdwyha1slgchsdv8xsai4aa7fr8-python3.6-pathos-0.2.0
wrapping `/nix/store/f43xrvdwyha1slgchsdv8xsai4aa7fr8-python3.6-pathos-0.2.0/bin/portpicker.py'...
/nix/store/b6jxblysm5r8dprp1fpdah748bw5rvgh-python2.7-pathos-0.2.0
wrapping `/nix/store/f43xrvdwyha1slgchsdv8xsai4aa7fr8-python3.6-pathos-0.2.0/bin/pathos_server.py'...
wrapping `/nix/store/f43xrvdwyha1slgchsdv8xsai4aa7fr8-python3.6-pathos-0.2.0/bin/tunneled_pathos_server.py'...
wrapping `/nix/store/f43xrvdwyha1slgchsdv8xsai4aa7fr8-python3.6-pathos-0.2.0/bin/pathos_tunnel.py'...
```
