From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgcleaner: init at v0.9.1
Date: Wed, 25 Oct 2017 23:03:12 +0000
Message-ID: <30799.rc147010142@nixpkgs.nixlore.dev>
In-Reply-To: <30799.rc147003922@nixpkgs.nixlore.dev>
References: <30799@nixpkgs.nixlore.dev> <30799.rc147003922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30799#discussion_r147010142
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/svgcleaner/default.nix b/pkgs/tools/graphics/svgcleaner/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  cargoSha256 = "1hl04wqdgspajf2w664i00vgp13yi0sxvjjpfs5vfhm641z3j69y";
> +
> +  meta = with stdenv.lib; {
> +    description = "A tool for tidying and optimizing SVGs";
> +    homepage = "https://github.com/RazrFalcon/svgcleaner";
> +    license = stdenv.lib.licenses.mit;

fixed 1e3995d3ea35f9e4f36bcd18235958759deeb64a
