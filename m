From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: 2.1.1 -> 2.1.2
Date: Tue, 07 Apr 2020 18:27:12 +0000
Message-ID: <84635.r389380794@nixpkgs.nixlore.dev>
In-Reply-To: <84635@nixpkgs.nixlore.dev>
References: <84635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84635#pullrequestreview-389380794
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] build package
```
 nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84635/build.nix
[21 built, 15 copied (1214.2 MiB), 1196.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84635
7 package built:
beneath-a-steel-sky broken-sword-25 drascula-the-vampire-strikes-back dreamweb flight-of-the-amazon-queen lure-of-the-temptress scummvm
```
- [x] tested all games and scumm, resisted the temptation to keep playing.

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
