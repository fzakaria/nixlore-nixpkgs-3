From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elasticsearch-curator: fix on staging
Date: Thu, 07 Jun 2018 13:01:54 +0000
Message-ID: <41603.c395411950@nixpkgs.nixlore.dev>
In-Reply-To: <41603@nixpkgs.nixlore.dev>
References: <41603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41603#issuecomment-395411950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41603&attempt_id=155b75a1-0a02-4300-a48c-0c19f20f0d86)

Attempted: python2.pkgs.certifi, python3.pkgs.certifi, python2.pkgs.elasticsearch-curator, python3.pkgs.elasticsearch-curator

Partial log (click to expand)
```
TOTAL                                  3086   1093    65%
----------------------------------------------------------------------
Ran 508 tests in 234.783s

OK (SKIP=1)
Shutting down....
/nix/store/ixpkgqg4pqgwg20mjp3g68jp0j5g8bfb-python2.7-certifi-2018.4.16
/nix/store/3imni9l57hfsv202w2dg5lb6r2llq3jk-python3.6-certifi-2018.4.16
/nix/store/7zid2zq68bhvbm0hiiqasdi80r26bypp-python2.7-elasticsearch-curator-5.5.2
/nix/store/my686p9wa8sawijxrsj85almrjhs93jx-python3.6-elasticsearch-curator-5.5.2
```
