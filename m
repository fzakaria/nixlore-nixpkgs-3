From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.memory_profiler: add plotting dependency, enable checks
Date: Tue, 30 Oct 2018 10:53:03 +0000
Message-ID: <49447.c434255162@nixpkgs.nixlore.dev>
In-Reply-To: <49447@nixpkgs.nixlore.dev>
References: <49447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49447#issuecomment-434255162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49447&attempt_id=d0688f7f-77b3-4413-aa2c-d8995bb9246a)

Attempted: python2Packages.memory_profiler, python3Packages.memory_profiler

Partial log (click to expand)
```
warning: no files found matching 'mprof.bat'
writing manifest file 'memory_profiler.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/ap4mg1d89wwmgxi1nakdaq8ircqp4c7d-python2.7-memory_profiler-0.54.0
/nix/store/dfqjq3n4rxcrpikiypq5ah8bmzlnnyw2-python3.6-memory_profiler-0.54.0
```
