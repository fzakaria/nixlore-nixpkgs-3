From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.8.3 -> 1.9.0
Date: Fri, 10 Jan 2020 10:31:32 +0000
Message-ID: <77425.c572979960@nixpkgs.nixlore.dev>
In-Reply-To: <77425@nixpkgs.nixlore.dev>
References: <77425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77425#issuecomment-572979960
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

successfully tested with nixpkgs-review
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-77425/build.nix
warning: unknown setting 'experimental-features'
[3 built, 97 copied (540.5 MiB), 123.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/77425
1 package built:
qutebrowser
```
