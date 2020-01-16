From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geckodriver: 0.22.0 -> 0.26.0
Date: Thu, 16 Jan 2020 18:18:23 +0000
Message-ID: <77802.rc367574889@nixpkgs.nixlore.dev>
In-Reply-To: <77802.rc367521588@nixpkgs.nixlore.dev>
References: <77802@nixpkgs.nixlore.dev> <77802.rc367521588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77802#discussion_r367574889
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
> @@ -1,26 +1,30 @@
> [...]
> -    repo = "geckodriver";
> -    rev = "v${version}";
> -    sha256 = "12m95lfqwdxs2m5kjh3yrpm9w2li5m8n3fw46a2nkxyfw6c94l4b";
> -  };
> +  src = let
> +    # Source revisions are noted alongside the binary releases:
> +    # https://github.com/mozilla/geckodriver/releases
> +    rev = "e9783a644016aa9b317887076618425586730d73";

If you strongly disagree, feel free to leave it as you like. :)
