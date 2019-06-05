From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Wed, 05 Jun 2019 15:20:56 +0000
Message-ID: <60151.c499129799@nixpkgs.nixlore.dev>
In-Reply-To: <60151@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#issuecomment-499129799
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have a way to supply secret API keys and tokens (`telegram.api_id`, `telegram.api_hash` and `telegram.bot_token`) outside of the world-readable nix store. This can be achieved by using an environment file if mautrix-telegram supports configuration overrides through environment variables.
