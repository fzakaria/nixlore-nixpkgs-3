From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests
Date: Wed, 18 Dec 2019 14:23:02 +0000
Message-ID: <75676.c567052269@nixpkgs.nixlore.dev>
In-Reply-To: <75676@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676#issuecomment-567052269
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no, on ofborg's x86-64-linux https://logs.nix.ci/?key=nixos/nixpkgs.75676&attempt_id=cd8a4609-393a-4ea0-b8b8-7c4690fca55b

Something is off, this works locally for me.

ofborg says `error: build of '/nix/store/6c9fix0ihav58s4yccbzp1gj6js4gd3p-python2.7-Babel-2.7.0.drv' failed`, but I get (with sandbox on NixOS) for the same derivation:

```
nix-store -r /nix/store/6c9fix0ihav58s4yccbzp1gj6js4gd3p-python2.7-Babel-2.7.0.drv
/nix/store/b4s1rz44d49sl1lkagvm2pji5lvj8psd-python2.7-Babel-2.7.0
```
