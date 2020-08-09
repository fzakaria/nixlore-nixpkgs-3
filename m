From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/caddy: add support for Caddy v2
Date: Sun, 09 Aug 2020 00:00:57 +0000
Message-ID: <86686.c670986579@nixpkgs.nixlore.dev>
In-Reply-To: <86686@nixpkgs.nixlore.dev>
References: <86686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86686#issuecomment-670986579
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ExecReload` has to be [updated](https://caddyserver.com/docs/v2-upgrade#command-line) as well:

> Signals are mostly the same, except USR1 and USR2 are no longer supported. Use the `caddy reload` command or the API instead to load new configuration.
