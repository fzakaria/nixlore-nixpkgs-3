From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: init at 0.8.3
Date: Tue, 01 Dec 2020 07:49:19 +0000
Message-ID: <84939.rc533131316@nixpkgs.nixlore.dev>
In-Reply-To: <84939@nixpkgs.nixlore.dev>
References: <84939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84939#discussion_r533131316
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/ocrfeeder/default.nix b/pkgs/desktops/gnome-3/apps/ocrfeeder/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://wiki.gnome.org/Apps/OCRFeeder";
> +    description = "Complete Optical Character Recognition and Document Analysis and Recognition program";
> +    maintainers = gnome3.maintainers;
> +    license = licenses.gpl2Plus;

Looks like GPL3+ according to [readme](https://gitlab.gnome.org/GNOME/ocrfeeder/-/blob/583e29e070302a38790b6ee320079d788e84bddf/README).
