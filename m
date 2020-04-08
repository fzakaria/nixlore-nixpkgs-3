From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep-all: 0.9.3 -> 0.9.5
Date: Wed, 08 Apr 2020 15:41:04 +0000
Message-ID: <84714.r390096574@nixpkgs.nixlore.dev>
In-Reply-To: <84714@nixpkgs.nixlore.dev>
References: <84714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84714#pullrequestreview-390096574
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] build on NixOS unstable:
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84714/build.nix
[4 built, 60 copied (3427.9 MiB), 507.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84714
1 package built:
ripgrep-all
```
- [x] grepped through a rather large PDF file, works fine.

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
