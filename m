From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update Python packages psycopg2, sqlparse, and pgcli
Date: Fri, 04 Oct 2019 06:12:19 +0000
Message-ID: <70257.r297278405@nixpkgs.nixlore.dev>
In-Reply-To: <70257@nixpkgs.nixlore.dev>
References: <70257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70257#pullrequestreview-297278405
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in the pgcli package
```
  Collecting psycopg2<2.8,>=2.7.4 (from pgcli==2.0.2)
    ERROR: Could not find a version that satisfies the requirement psycopg2<2.8,>=2.7.4 (from pgcli==2.0.2) (from versions: none)
  ERROR: No matching distribution found for psycopg2<2.8,>=2.7.4 (from pgcli==2.0.2)
cannot build derivation '/nix/store/d2w26j4lycc517ky4zn356xl9dj52sb2-env.drv': 1 dependencies couldn't be built
[35 built (1 failed), 88 copied (454.9 MiB), 136.1 MiB DL]
error: build of '/nix/store/d2w26j4lycc517ky4zn356xl9dj52sb2-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70257
1 package failed to build:
pgcli

24 package were build:
datadog-agent dd-agent matrix-synapse paperless pyrseas python27Packages.ase python27Packages.djmail python27Packages.pgspecial python27Packages.psycopg2 python37Packages.alerta-server python37Packages.ase python37Packages.boltztrap2 python37Packages.dftfit python37Packages.djmail python37Packages.hyperkitty python37Packages.lammps-cython python37Packages.mailman-web python37Packages.patator python37Packages.pgspecial python37Packages.psycopg2 pytrainer qgis qgis-unwrapped trytond
```
