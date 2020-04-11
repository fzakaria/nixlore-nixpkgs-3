From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 7.27 -> 7.28
Date: Sat, 11 Apr 2020 15:48:38 +0000
Message-ID: <84992.r391777322@nixpkgs.nixlore.dev>
In-Reply-To: <84992@nixpkgs.nixlore.dev>
References: <84992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84992#pullrequestreview-391777322
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] build on NixOS unstable
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84992/build.nix
[3 built, 7 copied (12.9 MiB), 2.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84992
1 package built:
gpxsee
```
- [x] tested binary, program starts

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
