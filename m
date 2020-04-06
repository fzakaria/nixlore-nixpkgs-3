From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmailctl: init at 0.6.0
Date: Mon, 06 Apr 2020 18:20:14 +0000
Message-ID: <84495.r388504543@nixpkgs.nixlore.dev>
In-Reply-To: <84495@nixpkgs.nixlore.dev>
References: <84495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84495#pullrequestreview-388504543
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] checked license
- [x] build packages
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84495/build.nix
[5 built, 110 copied (776.9 MiB), 181.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84495
1 package built:
gmailctl
```
- [x] binary works as far as outputting the help screen

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
