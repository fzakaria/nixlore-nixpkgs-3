From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tydra: init at 1.0.2
Date: Tue, 07 Apr 2020 18:05:53 +0000
Message-ID: <84636.r389365282@nixpkgs.nixlore.dev>
In-Reply-To: <84636@nixpkgs.nixlore.dev>
References: <84636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84636#pullrequestreview-389365282
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] checked license
- [x] build package
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84636/build.nix
[4 built, 1 copied, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84636
1 package built:
tydra
```
- [x] tested output binaries by executing tydra on the bookmarks example

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
