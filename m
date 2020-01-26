From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxtrotgps
Date: Sun, 26 Jan 2020 11:05:49 +0000
Message-ID: <78436.rc370990273@nixpkgs.nixlore.dev>
In-Reply-To: <78436.patch.f18604531390@nixpkgs.nixlore.dev>
References: <78436@nixpkgs.nixlore.dev> <78436.patch.f18604531390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78436#discussion_r370990273
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foxtrotgps/default.nix b/pkgs/applications/misc/foxtrotgps/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      small screens, and is especially suited to touch input. It spun off of
> +      tangoGPS in 2010 with a focus on cooperation and fostering community
> +      innovation.
> +    '';
> +    homepage = "https://www.foxtrotgps.org/";
> +    license = licenses.gpl2;
> +    platforms = platforms.unix;
> +    maintainer = with maintainers; [ wucke13 ];

```suggestion
    maintainers = with maintainers; [ wucke13 ];
```
