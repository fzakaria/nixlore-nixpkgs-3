From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] void: init at 1.1.5
Date: Mon, 07 Jan 2019 20:05:47 +0000
Message-ID: <53588.rc245781363@nixpkgs.nixlore.dev>
In-Reply-To: <53588.patch.66fe6f10fc79@nixpkgs.nixlore.dev>
References: <53588@nixpkgs.nixlore.dev> <53588.patch.66fe6f10fc79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53588#discussion_r245781363
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/void/default.nix b/pkgs/tools/misc/void/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  checkPhase = null;
> +
> +  cargoSha256 = "1rq947s82icl7gdkjynjwz426bpmd96dip2dv2y7p8rg7yz29x0m";
> +
> +  meta = with stdenv.lib; {
> +    description = "Terminal-based personal organizer";
> +    homepage = https://github.com/spacejam/void;
> +    license = licenses.mit;

The file Cargo.toml says GPL-3.0
