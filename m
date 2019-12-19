From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: init at 0.6.1
Date: Thu, 19 Dec 2019 14:11:37 +0000
Message-ID: <75897.rc359878041@nixpkgs.nixlore.dev>
In-Reply-To: <75897.rc359620591@nixpkgs.nixlore.dev>
References: <75897@nixpkgs.nixlore.dev> <75897.rc359620591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75897#discussion_r359878041
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/monitor/default.nix b/pkgs/applications/misc/monitor/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    gettext
> +    meson
> +    ninja
> +    vala
> +    pkgconfig

Good to know, thank's
