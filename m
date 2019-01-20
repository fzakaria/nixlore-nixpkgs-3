From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsuspender: init at 1.1
Date: Sun, 20 Jan 2019 21:19:22 +0000
Message-ID: <53850.rc249296021@nixpkgs.nixlore.dev>
In-Reply-To: <53850.rc249274391@nixpkgs.nixlore.dev>
References: <53850@nixpkgs.nixlore.dev> <53850.rc249274391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53850#discussion_r249296021
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xsuspender/default.nix b/pkgs/applications/misc/xsuspender/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Auto-suspend inactive X11 applications.";
> +    homepage = "https://kernc.github.io/xsuspender/";
> +    license = licenses.wtfpl;
> +    maintainers = with maintainers; [ offline ];
> +    platforms = platforms.linux;

I tested only on `linux`, i'm sure it's posix compatible and it works also on other platforms, but someone else will have to test on those.
