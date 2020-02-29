From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qimgv: init at 0.8.9
Date: Sat, 29 Feb 2020 23:36:52 +0000
Message-ID: <81344.c593006119@nixpkgs.nixlore.dev>
In-Reply-To: <81344@nixpkgs.nixlore.dev>
References: <81344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81344#issuecomment-593006119
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with nixpkgs-review , worked well !
```
`warning:` unknown setting 'experimental-features'
warning: unknown setting 'experimental-features'
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-81344/build.nix
warning: unknown setting 'experimental-features'
[3 built, 8 copied (12.0 MiB), 1.9 MiB DL]
https://github.com/NixOS/nixpkgs/pull/81344
1 package built:
qimgv

warning: unknown setting 'experimental-features'
$ nix-shell /home/teto/.cache/nixpkgs-review/pr-81344/shell.nix
warning: unknown setting 'experimental-features'

```
