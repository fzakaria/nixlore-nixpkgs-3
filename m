From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waitron: init at 2020-01-24
Date: Tue, 07 Apr 2020 12:32:39 +0000
Message-ID: <84572.r389068019@nixpkgs.nixlore.dev>
In-Reply-To: <84572@nixpkgs.nixlore.dev>
References: <84572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84572#pullrequestreview-389068019
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] checked license
- [x] build package
```$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84572/build.nix
[7 built, 4 copied (3.6 MiB), 1.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84572
1 package built:
waitron
```
- [x] binary works as far as outputting the help text

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
