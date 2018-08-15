From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.multiprocess: 0.70.4 -> 0.70.6.1
Date: Wed, 15 Aug 2018 08:49:17 +0000
Message-ID: <45047.c413134657@nixpkgs.nixlore.dev>
In-Reply-To: <45047@nixpkgs.nixlore.dev>
References: <45047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45047#issuecomment-413134657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45047&attempt_id=caf35169-138c-4161-8c2c-50d631565ef9)

Attempted: python36Packages.pathos, python27Packages.pathos

Partial log (click to expand)
```
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b3nd1183f1i1ajwjlsigagsa0fhi5vs1-python3.6-pathos-0.2.0/lib  /nix/store/b3nd1183f1i1ajwjlsigagsa0fhi5vs1-python3.6-pathos-0.2.0/bin
patching script interpreter paths in /nix/store/b3nd1183f1i1ajwjlsigagsa0fhi5vs1-python3.6-pathos-0.2.0
checking for references to /build in /nix/store/b3nd1183f1i1ajwjlsigagsa0fhi5vs1-python3.6-pathos-0.2.0...
wrapping `/nix/store/b3nd1183f1i1ajwjlsigagsa0fhi5vs1-python3.6-pathos-0.2.0/bin/pathos_tunnel.py'...
wrapping `/nix/store/b3nd1183f1i1ajwjlsigagsa0fhi5vs1-python3.6-pathos-0.2.0/bin/tunneled_pathos_server.py'...
wrapping `/nix/store/b3nd1183f1i1ajwjlsigagsa0fhi5vs1-python3.6-pathos-0.2.0/bin/portpicker.py'...
wrapping `/nix/store/b3nd1183f1i1ajwjlsigagsa0fhi5vs1-python3.6-pathos-0.2.0/bin/pathos_server.py'...
/nix/store/b3nd1183f1i1ajwjlsigagsa0fhi5vs1-python3.6-pathos-0.2.0
/nix/store/0a4p1hhmfqvnnzl5z1dbwwpys7my743j-python2.7-pathos-0.2.0
```
