From: "kernc" <kernc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsuspender: init at 1.1
Date: Sun, 20 Jan 2019 11:22:44 +0000
Message-ID: <53850.rc249274391@nixpkgs.nixlore.dev>
In-Reply-To: <53850.patch.a97966a9799c@nixpkgs.nixlore.dev>
References: <53850@nixpkgs.nixlore.dev> <53850.patch.a97966a9799c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53850#discussion_r249274391
X-GitHub-Login: kernc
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

The website claims the software should also work on `unix`, `gnu`, and `*bsd` (i.e. any POSIX system with X11).
