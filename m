From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various elementary necessaries
Date: Sat, 04 Aug 2018 22:21:58 +0000
Message-ID: <44471.c410481513@nixpkgs.nixlore.dev>
In-Reply-To: <44471@nixpkgs.nixlore.dev>
References: <44471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44471#issuecomment-410481513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44471&attempt_id=7652b367-082a-41d1-91a6-9aa5a574797c)

Attempted: scour

The following builds were skipped because they don't evaluate on x86_64-darwin: libunity, appstream

Partial log (click to expand)
```
writing top-level names to scour.egg-info/top_level.txt
reading manifest file 'scour.egg-info/SOURCES.txt'
writing manifest file 'scour.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/yhn2qm1lgbydnca7d2y4vvnxbgc333w9-scour-0.37
```
