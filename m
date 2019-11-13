From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdns-cli: init at 0.0.5
Date: Wed, 13 Nov 2019 17:17:22 +0000
Message-ID: <73313.rc345890444@nixpkgs.nixlore.dev>
In-Reply-To: <73313.rc345867048@nixpkgs.nixlore.dev>
References: <73313@nixpkgs.nixlore.dev> <73313.rc345867048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73313#discussion_r345890444
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tdns-cli/default.nix b/pkgs/tools/networking/tdns-cli/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "0nn036in5j1h0vxkwif0lf7fn900zy4f4kxlzy6qdx3jakgmxvwh";
> +  };
> +
> +  cargoSha256 = "0h41ws3jcxb90mhnznckfkfv0mpx6ykga7087bipbaw2fqhr7izd";
> +
> +  meta = with stdenv.lib; {
> +    description = "DNS tool that aims to replace dig and nsupdate";
> +    homepage = https://github.com/rotty/tdns-cli;

Thank you; fixed.
