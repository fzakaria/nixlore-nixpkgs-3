From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:28:37 +0000
Message-ID: <46488.c420049434@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420049434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=f55c3247-882a-4d9a-a3ef-9e5b861c1df9)

Attempted: python27Packages.us, python36Packages.us

Partial log (click to expand)
```
/build/us-1.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5d4i5f9w0car02yhizfh841rczigbrsr-python3.6-us-1.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5d4i5f9w0car02yhizfh841rczigbrsr-python3.6-us-1.0.0/lib  /nix/store/5d4i5f9w0car02yhizfh841rczigbrsr-python3.6-us-1.0.0/bin
patching script interpreter paths in /nix/store/5d4i5f9w0car02yhizfh841rczigbrsr-python3.6-us-1.0.0
checking for references to /build in /nix/store/5d4i5f9w0car02yhizfh841rczigbrsr-python3.6-us-1.0.0...
wrapping `/nix/store/5d4i5f9w0car02yhizfh841rczigbrsr-python3.6-us-1.0.0/bin/states'...
/nix/store/ayvllmv4icqn7a7k49a0dmf9ivffw4n3-python2.7-us-1.0.0
/nix/store/5d4i5f9w0car02yhizfh841rczigbrsr-python3.6-us-1.0.0
```
