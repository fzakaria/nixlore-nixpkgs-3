From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Sun, 17 Dec 2017 19:07:02 +0000
Message-ID: <32760.rc157376841@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.05ff56167f36@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.05ff56167f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r157376841
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibgen/default.nix b/pkgs/development/python-modules/pylibgen/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage    = "https://github.com/JoshuaRLi/pylibgen";
> +    description = "Programmatic Python interface for Library Genesis";
> +    license     = stdenv.lib.licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
> +    platforms   = stdenv.lib.platforms.unix;

why only .unix?
