From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.1.2188 -> 8.1.2237
Date: Tue, 12 Nov 2019 00:04:58 +0000
Message-ID: <72687.c552673591@nixpkgs.nixlore.dev>
In-Reply-To: <72687@nixpkgs.nixlore.dev>
References: <72687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72687#issuecomment-552673591
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review build failures seem unrelated:

  3 package are marked as broken and were skipped:
- backintime (faust2 ,vim_configurable ,unixtools.xxd)
  - backintime-qt4 (faust2 ,vim_configurable ,unixtools.xxd)
  - foo-yc20 (faust2 ,vim_configurable ,unixtools.xxd)

  4 package failed to build:
- astroid (faust2 ,vim_configurable ,unixtools.xxd)
  - python37Packages.cliff (faust2 ,vim_configurable ,unixtools.xxd)
  - python37Packages.optuna (faust2 ,vim_configurable ,unixtools.xxd)
  - python38Packages.cliff (faust2 ,vim_configurable ,unixtools.xxd)
