From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow X and cli-only builds on Darwin
Date: Mon, 10 Sep 2018 19:53:58 +0000
Message-ID: <45988.c420038935@nixpkgs.nixlore.dev>
In-Reply-To: <45988@nixpkgs.nixlore.dev>
References: <45988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45988#issuecomment-420038935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45988&attempt_id=cf8b616b-71af-480f-b8b5-7d6864eea650)

Attempted: emacs

Partial log (click to expand)
```
  /nix/store/fwi01pbhbk7fr4jjzv2hlsbdf9cw40fj-libXpm-3.5.12
  /nix/store/g5ccasdcpzizpbi671hzdsc7sq9k4jda-m17n-lib-1.8.0
copying path '/nix/store/fwi01pbhbk7fr4jjzv2hlsbdf9cw40fj-libXpm-3.5.12' from 'https://cache.nixos.org'...
copying path '/nix/store/5rsavwl32z1rm148v1h63b1ic6m2ck75-libungif-4.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/fvfbd2mg5lmi88v19bbnfia45nb7pcw8-m17n-db-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g5ccasdcpzizpbi671hzdsc7sq9k4jda-m17n-lib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/948cys869pqhdxar0wh0pljxgph1rwjq-libXaw-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/a4bfkidl5ay7yr0pdxkcvmnm6lkpybpq-libotf-0.9.16' from 'https://cache.nixos.org'...
copying path '/nix/store/2nyqz2d6n93ird83rf5l5zrrjmx02whq-emacs-26.1' from 'https://cache.nixos.org'...
/nix/store/2nyqz2d6n93ird83rf5l5zrrjmx02whq-emacs-26.1
```
