From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-client: create symlinks for libmariadb
Date: Wed, 09 Oct 2019 20:53:20 +0000
Message-ID: <70879.c540190518@nixpkgs.nixlore.dev>
In-Reply-To: <70879@nixpkgs.nixlore.dev>
References: <70879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70879#issuecomment-540190518
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @callahad not cheked with libmysql?

I don't really know my way around nixpkgs or mariadb, so this was a bit of a stab in the dark. :)

I thought `libmysql` was gone since c13c90393437a6d4375de5b23722e6222fe7404d, but trying this with `mariadb-connector-c` _does_ seem to work, even without this patch.

...so maybe I'm holding it wrong when trying to depend on `mariadb-client.dev`?
