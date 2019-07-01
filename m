From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dua: init at 2.1.5
Date: Mon, 01 Jul 2019 11:35:58 +0000
Message-ID: <63656.rc299000923@nixpkgs.nixlore.dev>
In-Reply-To: <63656.rc298999548@nixpkgs.nixlore.dev>
References: <63656@nixpkgs.nixlore.dev> <63656.rc298999548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63656#discussion_r299000923
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dua/default.nix b/pkgs/tools/misc/dua/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "Byron";
> +    repo = "dua-cli";
> +    rev = "v${version}";
> +    sha256 = "0m6a6pv998wzm9bpc8gykw4vvirjwgic48df7pawj299b3h9xg6d";
> +  };
> +
> +  cargoSha256 = "18r9b41ir7y4pdznk5w93923c1pagkw5g2gh7206k0zyv2119j29";
> +  cargoPatches = [ ./cargo-lock.patch ];

I upstreamed it in https://github.com/Byron/dua-cli/pull/19 but there has not been a release containing it yet. We can totally wait for that to happen :)
