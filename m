From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: 0.7.7 -> 0.7.8
Date: Tue, 24 Apr 2018 23:04:03 +0000
Message-ID: <39451.c384107096@nixpkgs.nixlore.dev>
In-Reply-To: <39451@nixpkgs.nixlore.dev>
References: <39451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39451#issuecomment-384107096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39451&attempt_id=58b5cc69-d42d-4503-88a1-2ee1ac56b6fd)

Attempted: appstream-glib

Partial log (click to expand)
```
    GEN cmd-list.made
make[1]: Entering directory '/build/git-2.16.3'
make[1]: 'GIT-VERSION-FILE' is up to date.
make[1]: Leaving directory '/build/git-2.16.3'
make: *** No rule to make target 'cmd-list.made', needed by 'doc.dep'.  Stop.
make: Leaving directory '/build/git-2.16.3/Documentation'
builder for '/nix/store/0342m75czil6d8n0g7djin44673llr6h-git-2.16.3.drv' failed with exit code 2
cannot build derivation '/nix/store/jl0bpz1pdhj7vywy4hpyyn497x3cc7hi-gcab-1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v7bxgslz0vjp798brpmv91xb83gaffil-appstream-glib-0.7.8.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/v7bxgslz0vjp798brpmv91xb83gaffil-appstream-glib-0.7.8.drv' failed
```
