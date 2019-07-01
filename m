From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.cjson: move to generated
Date: Mon, 01 Jul 2019 07:10:30 +0000
Message-ID: <62714.c507144150@nixpkgs.nixlore.dev>
In-Reply-To: <62714@nixpkgs.nixlore.dev>
References: <62714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62714#issuecomment-507144150
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one can set a PR that pins the version by setting the version in the appropriate column of the csv file maintainers/scripts/luarocks-packages.csv .
luarocks 3 introduced better support for testing so ideally lua-cjson would update their rockspec to launch their testsuite (should be easy since they already have a testsuite).

I had started some work in luarocks-nix towards better support of checkPhase and all but lacked time and a good example. This could be it.
