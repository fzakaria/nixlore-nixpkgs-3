From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-to-panel: init at v11
Date: Fri, 29 Dec 2017 19:17:36 +0000
Message-ID: <33177.rc159094813@nixpkgs.nixlore.dev>
In-Reply-To: <33177.rc159091453@nixpkgs.nixlore.dev>
References: <33177@nixpkgs.nixlore.dev> <33177.rc159091453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33177#discussion_r159094813
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/dash-to-panel/default.nix b/pkgs/desktops/gnome-3/extensions/dash-to-panel/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jderose9";
> +    repo = "dash-to-panel";
> +    rev = version;
> +    sha256 = "1bfcnrhw6w8yrz8sw520kwwshmplkg4awpvz07kg4d73m6zn4mw2";
> +  };
> +
> +  nativeBuildInputs = [

To be honest I just copied pretty much the whole of dash-to-dock, maybe that will also require an update then? Nonetheless, will fix it :)
