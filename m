From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Tue, 19 Jun 2018 10:49:12 +0000
Message-ID: <42122.rc196377049@nixpkgs.nixlore.dev>
In-Reply-To: <42122.rc195938362@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.rc195938362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r196377049
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-reader/0001-fix-prototypes.diff b/pkgs/development/guile-modules/guile-reader/0001-fix-prototypes.diff
> @@ -0,0 +1,26 @@
> +diff --git a/src/reader.c b/src/reader.c

Using single quotes, 'like this'? It just complains.
