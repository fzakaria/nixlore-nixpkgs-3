From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Mon, 15 Oct 2018 15:46:09 +0000
Message-ID: <19703.c429907558@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-429907558
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@florianjacob Yes, I fully agree that my code was way too complex. I would remove the overly complex modularization and support for multiple instances, but these main contributions I really liked:

- Nextcloud is used from store with separate stateful directories.
- Nextcloud installation and upgrades are run automatically.
- Optionally, appstore disabled and apps managed via nix.

I didn't check if (some of) these are part in the current service implementation. But great that there has been progress. :+1:
