From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluent-bit: init at 1.0.6
Date: Sat, 04 May 2019 03:41:35 +0000
Message-ID: <60887.rc280967900@nixpkgs.nixlore.dev>
In-Reply-To: <60887.patch.361c26316479@nixpkgs.nixlore.dev>
References: <60887@nixpkgs.nixlore.dev> <60887.patch.361c26316479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60887#discussion_r280967900
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fluent-bit/default.nix b/pkgs/tools/misc/fluent-bit/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +  name = "fluentbit";
> +  version = "1.0.6";
> +  buildInputs = [ cmake ];
> +  builder = ./builder.sh;
> +
> +  meta = with stdenv.lib; {
> +    description = "fluentbit";

The description should be not include the name of the software but instead describe what the software is/does.
