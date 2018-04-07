From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ewmh: init at 0.1.6
Date: Sat, 07 Apr 2018 10:10:18 +0000
Message-ID: <38532.c379458644@nixpkgs.nixlore.dev>
In-Reply-To: <38532@nixpkgs.nixlore.dev>
References: <38532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38532#issuecomment-379458644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38532&attempt_id=546b52ae-5aea-466e-92cc-8a5bf2aa3993)

Attempted: python2.pkgs.ewmh, python3.pkgs.ewmh

Partial log (click to expand)
```
Successfully installed ewmh-0.1.6
/build/ewmh-0.1.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/459rhvda7gxnq9j5997imndld7qw0ac1-python2.7-ewmh-0.1.6
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/459rhvda7gxnq9j5997imndld7qw0ac1-python2.7-ewmh-0.1.6/lib
patching script interpreter paths in /nix/store/459rhvda7gxnq9j5997imndld7qw0ac1-python2.7-ewmh-0.1.6
checking for references to /build in /nix/store/459rhvda7gxnq9j5997imndld7qw0ac1-python2.7-ewmh-0.1.6...
/nix/store/459rhvda7gxnq9j5997imndld7qw0ac1-python2.7-ewmh-0.1.6
/nix/store/0abdmkapnbcq3zjz3qnal13bariar8v1-python3.6-ewmh-0.1.6
```
