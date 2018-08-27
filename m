From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.1.7 -> 0.2.1
Date: Mon, 27 Aug 2018 08:16:09 +0000
Message-ID: <45560.c416151186@nixpkgs.nixlore.dev>
In-Reply-To: <45560@nixpkgs.nixlore.dev>
References: <45560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45560#issuecomment-416151186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45560&attempt_id=b2b194ce-4851-461d-bf3d-1546dc92eff1)

Attempted: pythonPackages.pyyaml

Partial log (click to expand)
```
!!str "foo bar"
%YAML 1.1
---
!!str "foo\n"
===========================================================================
TESTS: 2573
FAILURES: 4
error: Tests failed
builder for '/nix/store/bbvfmxqv38lrpah6wabzc1j0rznv6i7v-python2.7-PyYAML-3.13.drv' failed with exit code 1
error: build of '/nix/store/bbvfmxqv38lrpah6wabzc1j0rznv6i7v-python2.7-PyYAML-3.13.drv' failed
```
