From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 25 Nov 2020 22:04:48 +0000
Message-ID: <75866.rc530665749@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.ea15465201a3@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.ea15465201a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r530665749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spacenav-cube-example/default.nix b/pkgs/applications/misc/spacenav-cube-example/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://spacenav.sourceforge.net/";
> +    description = "An example application to test the spacenavd driver";
> +    license = licenses.bsd3;
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.sohalt ];

```suggestion
    maintainers = with maintainers; [ sohalt ];
```
