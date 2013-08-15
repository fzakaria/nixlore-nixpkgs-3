From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypi2nix - generating packages from pypi
Date: Thu, 15 Aug 2013 12:01:59 +0000
Message-ID: <815.c22698891@nixpkgs.nixlore.dev>
In-Reply-To: <815@nixpkgs.nixlore.dev>
References: <815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/815#issuecomment-22698891
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Eelco Dolstra (2013-08-15 03:25:10)

> I think this broke the Nixpkgs channel: http://hydra.nixos.org/build/5713172
> 
> attribute `Distutils2-1.0a4' missing
> 
> Could you run nix-env -f /my/nixpkgs -qa '*' --drv-path (or nixpkgs-lint, which
> also does that) to discover these problems before pushing?

fixing right now.

## 

Rok Garbas - http://www.garbas.si
