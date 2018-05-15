From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixopsUnstable: 1.6pre2276_9203440 -> 1.6.1pre2622_f10999a
Date: Tue, 15 May 2018 21:17:38 +0000
Message-ID: <40570.c389316583@nixpkgs.nixlore.dev>
In-Reply-To: <40570@nixpkgs.nixlore.dev>
References: <40570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40570#issuecomment-389316583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40570&attempt_id=d0b25bcb-4690-4874-8156-38e856de5522)

Attempted: nixopsUnstable

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/m6zzpjpiniimgpdqmfs986imqnhbbb9l-python2.7-libvirt-4.1.0
checking for references to /build in /nix/store/m6zzpjpiniimgpdqmfs986imqnhbbb9l-python2.7-libvirt-4.1.0...
running install tests
..
----------------------------------------------------------------------
Ran 2 tests in 0.244s

OK
cannot build derivation '/nix/store/gg8fy8ryr21hv466wvnxax9kmxmjpx8l-nixops-1.6.1pre2622_f10999a.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gg8fy8ryr21hv466wvnxax9kmxmjpx8l-nixops-1.6.1pre2622_f10999a.drv' failed
```
