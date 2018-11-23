From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rspamd: add hyperscan, drop obsoleted dependencies
Date: Fri, 23 Nov 2018 18:16:53 +0000
Message-ID: <49915.rc236002948@nixpkgs.nixlore.dev>
In-Reply-To: <49915.patch.3e1acb0b44fb@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev> <49915.patch.3e1acb0b44fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915#discussion_r236002948
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyperscan/default.nix b/pkgs/development/libraries/hyperscan/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      matching of large numbers (up to tens of thousands) of regular
> +      expressions and for the matching of regular expressions across 
> +      streams of data.
> +
> +      Hyperscan is typically used in a DPI library stack.
> +    '';
> +
> +    homepage = https://intel.github.io/hyperscan;

That's a 404 --> https://www.hyperscan.io/
