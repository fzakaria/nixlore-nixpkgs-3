From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cinnabar: init at 0.5.4
Date: Mon, 06 Apr 2020 18:30:09 +0000
Message-ID: <84247.r388511716@nixpkgs.nixlore.dev>
In-Reply-To: <84247@nixpkgs.nixlore.dev>
References: <84247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84247#pullrequestreview-388511716
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] checked license
- [x] build package
```
 nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84247/build.nix
[3 built, 30 copied (74.5 MiB), 11.8 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84247
1 package built:
gitAndTools.git-cinnabar
```
- [x] output binaries work as far as outputting help text, found no quick way to check against a real repository

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
