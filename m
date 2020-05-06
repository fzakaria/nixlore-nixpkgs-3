From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.ldap is broken
Date: Wed, 06 May 2020 11:16:26 +0000
Message-ID: <86305.c624588814@nixpkgs.nixlore.dev>
In-Reply-To: <86305@nixpkgs.nixlore.dev>
References: <86305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86305#issuecomment-624588814
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the slapd module with just the following options: `enable`, `urlList`, `defaultSchemas = true`, `database = "bdb"`, `suffix`, `rootdn`, `rootpw`, `dataDir`, a few indices in `extraDatabaseConfig` and all the contents in `declarativeContents`.

While this definitely is not an advanced use case of it, it works without a hitch.

So, IMO, removing this module would be a net loss.
