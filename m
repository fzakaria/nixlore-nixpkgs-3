From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shfmt: 3.0.2 -> 3.1.0
Date: Tue, 07 Apr 2020 12:22:45 +0000
Message-ID: <84594.r389060559@nixpkgs.nixlore.dev>
In-Reply-To: <84594@nixpkgs.nixlore.dev>
References: <84594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84594#pullrequestreview-389060559
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] build package
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84594/build.nix
[4 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84594
1 package built:
shfmt
```
- [x] tested against a simple shell file, formats it correctly.

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
