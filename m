From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.1.7 -> 0.2.1
Date: Mon, 27 Aug 2018 08:15:51 +0000
Message-ID: <45560.c416151111@nixpkgs.nixlore.dev>
In-Reply-To: <45560@nixpkgs.nixlore.dev>
References: <45560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45560#issuecomment-416151111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45560&attempt_id=1ccf9c4d-e201-4f4c-a9f5-d84a1ede48be)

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
builder for '/nix/store/p5gm2q41883ifn1f9av4czk07yndzwvb-python2.7-PyYAML-3.13.drv' failed with exit code 1
error: build of '/nix/store/p5gm2q41883ifn1f9av4czk07yndzwvb-python2.7-PyYAML-3.13.drv' failed
```
