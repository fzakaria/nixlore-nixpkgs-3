From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgcleaner: init at v0.9.1
Date: Wed, 25 Oct 2017 22:26:35 +0000
Message-ID: <30799.rc147003922@nixpkgs.nixlore.dev>
In-Reply-To: <30799.patch.17af9f8d4da7@nixpkgs.nixlore.dev>
References: <30799@nixpkgs.nixlore.dev> <30799.patch.17af9f8d4da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30799#discussion_r147003922
X-GitHub-Login: vbgl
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

Isn’t the license GPL-2.0 rather than MIT?
