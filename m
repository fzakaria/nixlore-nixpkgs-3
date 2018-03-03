From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Py junos eznc
Date: Sat, 03 Mar 2018 17:33:51 +0000
Message-ID: <36215.c370165207@nixpkgs.nixlore.dev>
In-Reply-To: <36215@nixpkgs.nixlore.dev>
References: <36215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36215#issuecomment-370165207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36215&attempt_id=df8dc1f3-5a81-46ec-8ee9-1dbca7fecef8)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/svypmqgkb67lsy0lrm8lp3niava3nl07-python3.6-scp-0.10.2
Successfully installed ncclient-0.5.3
/private/tmp/nix-build-python2.7-ncclient-0.5.3.drv-0/ncclient-0.5.3
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dhngdiyjrjw14s6l6c667x02x1yv6vqn-python2.7-ncclient-0.5.3/lib
patching script interpreter paths in /nix/store/dhngdiyjrjw14s6l6c667x02x1yv6vqn-python2.7-ncclient-0.5.3
building of '/nix/store/hvwn8fn6lidr011izvs4cjcllz18046w-python2.7-pyserial-3.4.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/ji9fm886kgzjc9frr8i98yj043jwdn8j-python2.7-junos-eznc-2.1.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ji9fm886kgzjc9frr8i98yj043jwdn8j-python2.7-junos-eznc-2.1.7.drv' failed
```
