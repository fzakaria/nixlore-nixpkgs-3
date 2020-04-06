From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hactool: init at 1.3.3
Date: Mon, 06 Apr 2020 18:16:17 +0000
Message-ID: <84494.r388501765@nixpkgs.nixlore.dev>
In-Reply-To: <84494@nixpkgs.nixlore.dev>
References: <84494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84494#pullrequestreview-388501765
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] checked license
- [x] build binaries
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84494/build.nix
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84494
1 package built:
hactool
```
- [x] program works in so far that it outputs the help section

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
