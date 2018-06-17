From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sun, 17 Jun 2018 23:13:18 +0000
Message-ID: <42122.rc195944645@nixpkgs.nixlore.dev>
In-Reply-To: <42122.rc195938362@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.rc195938362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r195944645
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-reader/0001-fix-prototypes.diff b/pkgs/development/guile-modules/guile-reader/0001-fix-prototypes.diff
> @@ -0,0 +1,26 @@
> +diff --git a/src/reader.c b/src/reader.c

Yes, the id is necessary for immutable file (it is a commit hash).

Patches other than ones specific to Nix have no business being in Nixpkgs. Fixes should always go to upstream and patch obtained from there. Temporarily, we can use patches from other downstreams but the patch needs to be sent upstream eventually.
