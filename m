From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ncclient: refactor + init pythonPackages.selectors2
Date: Fri, 07 Sep 2018 14:50:15 +0000
Message-ID: <46186.c419463928@nixpkgs.nixlore.dev>
In-Reply-To: <46186@nixpkgs.nixlore.dev>
References: <46186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46186#issuecomment-419463928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46186&attempt_id=b84f3ccd-9553-4621-87ac-cf2970943e7a)

Attempted: python36Packages.selectors2, python27Packages.selectors2, python27Packages.ncclient

Partial log (click to expand)
```
/build/ncclient-0.6.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4yv3gi3jamvis7n3almwqpa5m4v8hbfg-python2.7-ncclient-0.6.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4yv3gi3jamvis7n3almwqpa5m4v8hbfg-python2.7-ncclient-0.6.2/lib
patching script interpreter paths in /nix/store/4yv3gi3jamvis7n3almwqpa5m4v8hbfg-python2.7-ncclient-0.6.2
checking for references to /build in /nix/store/4yv3gi3jamvis7n3almwqpa5m4v8hbfg-python2.7-ncclient-0.6.2...
/nix/store/snv1s9mgqyh2qxbva0d6lciz24127njj-python3.6-selectors2-2.0.1
/nix/store/3bh0kars7lxq1569bfmals3saf7jghk6-python2.7-selectors2-2.0.1
/nix/store/4yv3gi3jamvis7n3almwqpa5m4v8hbfg-python2.7-ncclient-0.6.2
```
