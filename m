From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cinnamon.cinnamon-screensaver: init at 4.4.0
Date: Sun, 26 Apr 2020 18:29:27 +0000
Message-ID: <86069.rc415370901@nixpkgs.nixlore.dev>
In-Reply-To: <86069.patch.e5b0918395cc@nixpkgs.nixlore.dev>
References: <86069@nixpkgs.nixlore.dev> <86069.patch.e5b0918395cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86069#discussion_r415370901
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/iso-flags/default.nix b/pkgs/data/icons/iso-flags/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "17bm7w4md56xywixfvp7vr3d6ihvxk3383i9i4rpmgm6qa9dyxdl";
> +  };
> +
> +  nativeBuildInputs = [
> +    perl
> +    inkscape
> +    librsvg
> +  ] ++ (with perlPackages; [

I think there's a perl.withPackages now
