From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1709 xscreensaver
Date: Fri, 02 Mar 2018 12:15:05 +0000
Message-ID: <36208.c369905875@nixpkgs.nixlore.dev>
In-Reply-To: <36208@nixpkgs.nixlore.dev>
References: <36208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36208#issuecomment-369905875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36208&attempt_id=27d590e0-b76b-43e9-b955-3438106a59f7)

Partial log (click to expand)
```
shrinking /nix/store/psxzh3ghxiqkmsxd8283hw5r2r223g05-xscreensaver-5.38/libexec/xscreensaver/glblur
shrinking /nix/store/psxzh3ghxiqkmsxd8283hw5r2r223g05-xscreensaver-5.38/libexec/xscreensaver/pipes
shrinking /nix/store/psxzh3ghxiqkmsxd8283hw5r2r223g05-xscreensaver-5.38/libexec/xscreensaver/qix
shrinking /nix/store/psxzh3ghxiqkmsxd8283hw5r2r223g05-xscreensaver-5.38/libexec/xscreensaver/crackberg
shrinking /nix/store/psxzh3ghxiqkmsxd8283hw5r2r223g05-xscreensaver-5.38/libexec/xscreensaver/molecule
gzipping man pages under /nix/store/psxzh3ghxiqkmsxd8283hw5r2r223g05-xscreensaver-5.38/share/man/
stripping (with flags -S) in /nix/store/psxzh3ghxiqkmsxd8283hw5r2r223g05-xscreensaver-5.38/libexec  /nix/store/psxzh3ghxiqkmsxd8283hw5r2r223g05-xscreensaver-5.38/bin 
patching script interpreter paths in /nix/store/psxzh3ghxiqkmsxd8283hw5r2r223g05-xscreensaver-5.38
/nix/store/psxzh3ghxiqkmsxd8283hw5r2r223g05-xscreensaver-5.38/libexec/xscreensaver/ljlatest: interpreter directive changed from "/bin/sh" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-xscreensaver-5.38.drv-0 in /nix/store/psxzh3ghxiqkmsxd8283hw5r2r223g05-xscreensaver-5.38...
```
