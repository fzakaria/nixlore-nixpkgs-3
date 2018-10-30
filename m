From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.memory_profiler: add plotting dependency, enable checks
Date: Tue, 30 Oct 2018 10:53:53 +0000
Message-ID: <49447.c434255377@nixpkgs.nixlore.dev>
In-Reply-To: <49447@nixpkgs.nixlore.dev>
References: <49447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49447#issuecomment-434255377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49447&attempt_id=9e94e59d-666f-4747-906e-0f12060365b4)

Attempted: python2Packages.memory_profiler, python3Packages.memory_profiler

Partial log (click to expand)
```
warning: no files found matching 'mprof.bat'
writing manifest file 'memory_profiler.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/5ly7bl4warpf0n4sva343i4cvip7fcmq-python2.7-memory_profiler-0.54.0
/nix/store/zykp0a02gbgdshjp4xsj2gs5bqiygj0i-python3.6-memory_profiler-0.54.0
```
