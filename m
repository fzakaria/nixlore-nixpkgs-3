From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: fix quoted queries
Date: Sun, 11 Aug 2019 19:51:22 +0000
Message-ID: <66401.c520255306@nixpkgs.nixlore.dev>
In-Reply-To: <66401@nixpkgs.nixlore.dev>
References: <66401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66401#issuecomment-520255306
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested `postgresql_9_4` and `./nixos/tests/nextcloud/with-postgresql-and-redis.nix`.

It may be that somebody had already performed the escaping, like `ensureDatabases = [ ''"foo.bar"'' ];`... but this wasn't yet officially released... so, bad luck for them!
