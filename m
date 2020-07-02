From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: init at 0.6.3
Date: Thu, 02 Jul 2020 22:27:53 +0000
Message-ID: <86495.rc449292792@nixpkgs.nixlore.dev>
In-Reply-To: <86495.rc448778340@nixpkgs.nixlore.dev>
References: <86495@nixpkgs.nixlore.dev> <86495.rc448778340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86495#discussion_r449292792
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # Some tests require networking
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross-platform Text Expander written in Rust";
> +    homepage = "https://espanso.org";
> +    license = licenses.gpl3;

Based on similar PR comments, it should yes. I just updated the file accordingly.
