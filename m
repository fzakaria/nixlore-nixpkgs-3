From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlog: init at 2.0.15
Date: Tue, 17 Jul 2018 11:22:28 +0000
Message-ID: <43606.rc202984118@nixpkgs.nixlore.dev>
In-Reply-To: <43606.patch.325dd796d181@nixpkgs.nixlore.dev>
References: <43606@nixpkgs.nixlore.dev> <43606.patch.325dd796d181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43606#discussion_r202984118
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xlog/default.nix b/pkgs/applications/misc/xlog/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    url = "http://download.savannah.gnu.org/releases/xlog/${name}.tar.gz";
> +    sha256 = "0an883wqw3zwpw8nqinm9cb17hp2xw9vf603k4l2345p61jqdw2j";
> +  };
> +
> +  buildInputs = [glib pkgconfig gtk2 hamlib];
> +
> +  meta = with stdenv.lib; {
> +    description = "an amateur radio logging program";

Please upper case the first letter
