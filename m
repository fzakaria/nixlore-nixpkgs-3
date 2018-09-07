From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ncclient: refactor + init pythonPackages.selectors2
Date: Fri, 07 Sep 2018 07:06:13 +0000
Message-ID: <46186.c419344185@nixpkgs.nixlore.dev>
In-Reply-To: <46186@nixpkgs.nixlore.dev>
References: <46186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46186#issuecomment-419344185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46186&attempt_id=49ca2ede-4319-47f6-8352-9d69ed039d0f)

Attempted: python36Packages.selectors2, python27Packages.selectors2

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/avw7k2i1bgpz2hyxa9bw9dd2548qbjh2-python3.6-selectors2-2.0.1
checking for references to /build in /nix/store/avw7k2i1bgpz2hyxa9bw9dd2548qbjh2-python3.6-selectors2-2.0.1...
running install tests
SSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSS................................SSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSS...S..............................S................................SS
----------------------------------------------------------------------
Ran 196 tests in 5.937s

OK (SKIP=99)
/nix/store/avw7k2i1bgpz2hyxa9bw9dd2548qbjh2-python3.6-selectors2-2.0.1
/nix/store/yqs3jyr3a9bbdymzydjrzidys5w8mcly-python2.7-selectors2-2.0.1
```
