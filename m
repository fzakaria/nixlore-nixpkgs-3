From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: 0.7.7 -> 0.7.8
Date: Tue, 24 Apr 2018 22:58:38 +0000
Message-ID: <39451.c384105810@nixpkgs.nixlore.dev>
In-Reply-To: <39451@nixpkgs.nixlore.dev>
References: <39451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39451#issuecomment-384105810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39451&attempt_id=aaa06f06-657d-4c3f-ba4f-b5294019ac41)

Attempted: appstream-glib

Partial log (click to expand)
```
    GEN cmd-list.made
make[1]: Entering directory '/build/git-2.16.3'
make[1]: 'GIT-VERSION-FILE' is up to date.
make[1]: Leaving directory '/build/git-2.16.3'
make: *** No rule to make target 'cmd-list.made', needed by 'doc.dep'.  Stop.
make: Leaving directory '/build/git-2.16.3/Documentation'
builder for '/nix/store/16cnpcnvfb52q74da98hd0fmq508nkgn-git-2.16.3.drv' failed with exit code 2
cannot build derivation '/nix/store/74r8xh73bpmh90ww4sr43bccd7alqyll-gcab-1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cbl3kzqln4jl6nnsxahjwb2s76mi5zlv-appstream-glib-0.7.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cbl3kzqln4jl6nnsxahjwb2s76mi5zlv-appstream-glib-0.7.8.drv' failed
```
