From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pkgconfig: 1.1.0 -> 1.3.1
Date: Thu, 26 Apr 2018 19:38:28 +0000
Message-ID: <36434.c384764890@nixpkgs.nixlore.dev>
In-Reply-To: <36434@nixpkgs.nixlore.dev>
References: <36434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36434#issuecomment-384764890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36434&attempt_id=2f9f83bc-4ef9-477a-8c52-90a4b3a2144b)

Attempted: python2.pkgs.pkgconfig, python3.pkgs.pkgconfig

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5i6kv2iwsa3jqaf98sapaigr3v6h9d35-python3.6-pkgconfig-1.3.1
checking for references to /build in /nix/store/5i6kv2iwsa3jqaf98sapaigr3v6h9d35-python3.6-pkgconfig-1.3.1...
running install tests
.......
----------------------------------------------------------------------
Ran 7 tests in 0.089s

OK
/nix/store/h1c2qksh3la8zva6q8wagf1b7ziar89y-python2.7-pkgconfig-1.3.1
/nix/store/5i6kv2iwsa3jqaf98sapaigr3v6h9d35-python3.6-pkgconfig-1.3.1
```
