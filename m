From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cftime: 1.0.1 -> 1.0.2.1
Date: Sun, 11 Nov 2018 00:56:15 +0000
Message-ID: <49991.c437634371@nixpkgs.nixlore.dev>
In-Reply-To: <49991@nixpkgs.nixlore.dev>
References: <49991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49991#issuecomment-437634371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49991&attempt_id=1d54dc51-2271-49e1-ab70-c5a190106093)

Attempted: python27Packages.cftime, python27Packages.netcdf4, python36Packages.boltztrap2, python36Packages.cftime, python36Packages.netcdf4

Partial log (click to expand)
```
        this->tensors.emplace_back(tensor);
                      ^~~~~~~~~~~~
                      __emplace_back
/nix/store/lxi68avn1z2ihd4xxma4wl7y5ws19sg3-libc++-5.0.2/include/c++/v1/vector:679:10: note: '__emplace_back' declared here
    void __emplace_back(const value_type& __x) { push_back(__x); }
         ^
8 warnings and 11 errors generated.
error: command 'clang++' failed with exit status 1
builder for '/nix/store/1hxaywq8p3b9v2d3hvcqff35j0cicd04-python3.6-BoltzTraP2-18.9.1.drv' failed with exit code 1
error: build of '/nix/store/1hxaywq8p3b9v2d3hvcqff35j0cicd04-python3.6-BoltzTraP2-18.9.1.drv' failed
```
