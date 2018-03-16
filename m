From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpx: init at 2.5.2
Date: Fri, 16 Mar 2018 17:13:22 +0000
Message-ID: <37150.c373782598@nixpkgs.nixlore.dev>
In-Reply-To: <37150@nixpkgs.nixlore.dev>
References: <37150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37150#issuecomment-373782598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37150&attempt_id=de899ba4-c1c1-4233-bdc8-195115339ca7)

Attempted: gpx

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-gpx-2.5.2.drv-0/source'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gpx-2.5.2.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-gpx-2.5.2.drv-0/source'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6s00h8zdhz73szm77w4wpgqi622mj6ai-gpx-2.5.2/bin
patching script interpreter paths in /nix/store/6s00h8zdhz73szm77w4wpgqi622mj6ai-gpx-2.5.2
/nix/store/6s00h8zdhz73szm77w4wpgqi622mj6ai-gpx-2.5.2
```
