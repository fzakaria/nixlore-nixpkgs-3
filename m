From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various python
Date: Thu, 16 Feb 2017 16:57:57 +0000
Message-ID: <22873.c280390590@nixpkgs.nixlore.dev>
In-Reply-To: <22873@nixpkgs.nixlore.dev>
References: <22873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22873#issuecomment-280390590
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still no luck, not sure what's up, could be related to 2aff29c7b202725933dd5306eed4241fe86be0b9 by @vcunat ?

In any case, I build by hand:

```
nix-build -A pythonPackages.tables
nix-build -A pythonPackages.Logbook
nix-build -A python3Packages.tables
nix-build -A python3Packages.Logbook
```

and everything succeeded
