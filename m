From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.3 -> 2.2.5
Date: Thu, 04 Jul 2019 13:54:57 +0000
Message-ID: <64302.rc300409718@nixpkgs.nixlore.dev>
In-Reply-To: <64302.patch.5521aae4b926@nixpkgs.nixlore.dev>
References: <64302@nixpkgs.nixlore.dev> <64302.patch.5521aae4b926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64302#discussion_r300409718
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
> @@ -4,9 +4,9 @@
>  let
>    # NOTE: bumping the version and updating the hash is insufficient;
>    # you must use bundix to generate a new gemset.nix in the Vagrant source.

I feel that we're missing changes needed in this PR.
