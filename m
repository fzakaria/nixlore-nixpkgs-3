From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypi2nix - generating packages from pypi
Date: Thu, 15 Aug 2013 01:25:10 +0000
Message-ID: <815.c22679708@nixpkgs.nixlore.dev>
In-Reply-To: <815@nixpkgs.nixlore.dev>
References: <815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/815#issuecomment-22679708
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke the Nixpkgs channel: http://hydra.nixos.org/build/5713172

```
attribute `Distutils2-1.0a4' missing
```

Could you run `nix-env -f /my/nixpkgs -qa '*' --drv-path` (or nixpkgs-lint, which also does that) to discover these problems before pushing?
