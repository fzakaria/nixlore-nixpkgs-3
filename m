From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added ssl_dh using security.dhparams
Date: Sun, 29 Apr 2018 20:30:58 +0000
Message-ID: <39507.c385279214@nixpkgs.nixlore.dev>
In-Reply-To: <39507@nixpkgs.nixlore.dev>
References: <39507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39507#issuecomment-385279214
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leenaars , the path will be created and managed by the [dhparams service](https://github.com/NixOS/nixpkgs/blob/release-18.03/nixos/modules/security/dhparams.nix#L100). It should however use `config.security.dhparams.path` instead of the hardcoded one as pointed out by @Ekleog
