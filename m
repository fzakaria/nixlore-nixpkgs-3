From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veracrypt: init at 1.19
Date: Tue, 28 Mar 2017 23:06:03 +0000
Message-ID: <24424.rc108558755@nixpkgs.nixlore.dev>
In-Reply-To: <24424.patch.2c81510a1aac@nixpkgs.nixlore.dev>
References: <24424@nixpkgs.nixlore.dev> <24424.patch.2c81510a1aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24424#discussion_r108558755
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/veracrypt/default.nix b/pkgs/applications/misc/veracrypt/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    '';
> +
> +  meta = {
> +    description = "Free Open-Source filesystem on-the-fly encryption";
> +    homepage = https://veracrypt.codeplex.com/;
> +    license = "VeraCrypt License";
> +    maintainers = null; # TO DEFINE
> +    platforms = with stdenv.lib.platforms; linux;

Should be platforms = platforms.linux since it is only one platform
