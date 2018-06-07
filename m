From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elasticsearch-curator: fix on staging
Date: Thu, 07 Jun 2018 13:09:34 +0000
Message-ID: <41603.c395414219@nixpkgs.nixlore.dev>
In-Reply-To: <41603@nixpkgs.nixlore.dev>
References: <41603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41603#issuecomment-395414219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41603&attempt_id=07bafb27-f355-4880-b401-746e150b6fe1)

Attempted: python2.pkgs.certifi, python3.pkgs.certifi, python2.pkgs.elasticsearch-curator, python3.pkgs.elasticsearch-curator

Partial log (click to expand)
```
curator/validators/config_file.py         4      4     0%
curator/validators/filters.py            32     10    69%
curator/validators/options.py            13     13     0%
curator/validators/schemacheck.py        41      8    80%
---------------------------------------------------------
TOTAL                                  3086   1095    65%
----------------------------------------------------------------------
Ran 508 tests in 150.806s

OK (SKIP=1)
```
