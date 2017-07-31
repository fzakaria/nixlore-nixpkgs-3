From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert libs to a fixed-point
Date: Mon, 31 Jul 2017 11:04:39 +0000
Message-ID: <27797.rc130325219@nixpkgs.nixlore.dev>
In-Reply-To: <27797.patch.152c63c9ff82@nixpkgs.nixlore.dev>
References: <27797@nixpkgs.nixlore.dev> <27797.patch.152c63c9ff82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27797#discussion_r130325219
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1,10 +1,12 @@
> [...]
> +
> +with (lib.lists);
> +with (lib.strings);
> +with (lib.trivial);
> +with (lib.attrsets);
> +with (lib.options);
> +with (lib.debug);
> +with (lib.types);

The parentheses are unnecessary here.
