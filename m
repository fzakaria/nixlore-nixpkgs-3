From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Mon, 01 Apr 2019 03:03:21 +0000
Message-ID: <58634.rc270705667@nixpkgs.nixlore.dev>
In-Reply-To: <58634.rc270685907@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.rc270685907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270705667
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-desktop-schemas/default.nix b/pkgs/desktops/deepin/deepin-desktop-schemas/default.nix
> @@ -1,21 +1,22 @@
> [...]
> -    sha256 = "10x0rh9z925yzyp8h0vgmg4313smvran06lvr12c3931qkmkzwgq";
> +    sha256 = "0bamjcpmsl8xhw3ksgl11wv5xwcdhrkl1namikfzc4an03sk1rdq";
>    };
>  
>    nativeBuildInputs = [
> -    python
> +    python3
> +    gnome3.glib.dev

Done.
