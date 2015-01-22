From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycarddav + vobject
Date: Thu, 22 Jan 2015 09:52:01 +0000
Message-ID: <5889.c70995892@nixpkgs.nixlore.dev>
In-Reply-To: <5889@nixpkgs.nixlore.dev>
References: <5889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5889#issuecomment-70995892
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine and builds over here. Travis error seems unrelated:

```
[31;1merror:[0m getting status of â€˜/home/travis/build/NixOS/nixpkgs/pkgs/tools/package-management/gem-nixâ€™: No such file or directory
travis_time:end:29cf558b:start=1421918029600580900,finish=1421918058264043396,duration=28663462496
[0K
[31;1mThe command "./maintainers/scripts/travis-nox-review-pr.sh nix" failed and exited with 1 during .[0m
```
