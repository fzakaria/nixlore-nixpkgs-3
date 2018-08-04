From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various elementary necessaries
Date: Sat, 04 Aug 2018 21:05:50 +0000
Message-ID: <44471.rc207719442@nixpkgs.nixlore.dev>
In-Reply-To: <44471.patch.5d95f474d885@nixpkgs.nixlore.dev>
References: <44471@nixpkgs.nixlore.dev> <44471.patch.5d95f474d885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44471#discussion_r207719442
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/scour/default.nix b/pkgs/tools/graphics/scour/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "An SVG Optimizer / Cleaner ";
> +    homepage = https://github.com/scour-project/scour;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ worldofpeace ];
> +    platforms = platforms.unix;
> +  };
> +}

Missing final `\n`
