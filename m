From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS unstable not updating / hydra is down
Date: Fri, 27 Jan 2017 05:18:09 +0000
Message-ID: <22194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22194
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Looks like hydra is down:

```
DBIx::Class::Storage::DBI::catch {...} (): DBI Connection failed: DBI connect('dbname=hydra;user=hydra;','',...) failed: could not connect to server: No such file or directory
Is the server running locally and accepting
connections on Unix domain socket "/tmp/.s.PGSQL.5432"? at /nix/store/d38294yk1n439fppd1rbpihnxih9mg94-hydra-perl-deps/lib/perl5/site_perl/5.22.2/DBIx/Class/Storage/DBI.pm line 1517. at /nix/store/pkc8nj14mkmd3z2x82ik993p7kfvr1z2-hydra-0.1.1234.abcdef/libexec/hydra/lib/Hydra/Helper/CatalystUtils.pm line 357
```

Cc: @grahamc @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22194
