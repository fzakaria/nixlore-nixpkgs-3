From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.rq: 1.2.2 -> 1.3.0
Date: Mon, 16 Mar 2020 01:54:38 +0000
Message-ID: <82702.r374874479@nixpkgs.nixlore.dev>
In-Reply-To: <82702@nixpkgs.nixlore.dev>
References: <82702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82702#pullrequestreview-374874479
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM - Builds with python 2 and python 3
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/jflabonte/.cache/nixpkgs-review/pr-82702/build.nix
[6 built, 147 copied (241.3 MiB), 43.6 MiB DL]
https://github.com/NixOS/nixpkgs/pull/82702
4 package built:
python27Packages.rq python37Packages.rq python37Packages.sentry-sdk python38Packages.rq

$ nix-shell /home/jflabonte/.cache/nixpkgs-review/pr-82702/shell.nix
````

Reviewed-by: JeffLabonte <JeffLabonte@users.noreply.github.com>
