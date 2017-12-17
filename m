From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Sun, 17 Dec 2017 19:06:53 +0000
Message-ID: <32760.rc157376836@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.4286adb4c87c@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.4286adb4c87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r157376836
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/papis-python-rofi/default.nix b/pkgs/development/python-modules/papis-python-rofi/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  meta = {
> +    homepage    = https://github.com/alejandrogallo/python-rofi;
> +    description = "Create simple GUIs using the Rofi application";
> +    license     = stdenv.lib.licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
> +    platforms   = stdenv.lib.platforms.unix;

why only .unix?
