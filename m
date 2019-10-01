From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cawbird: init at 1.0.1, replace corebird
Date: Tue, 01 Oct 2019 17:02:48 +0000
Message-ID: <70168.rc330168724@nixpkgs.nixlore.dev>
In-Reply-To: <70168.patch.e1c7d2079336@nixpkgs.nixlore.dev>
References: <70168@nixpkgs.nixlore.dev> <70168.patch.e1c7d2079336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70168#discussion_r330168724
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cawbird/default.nix b/pkgs/applications/networking/cawbird/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = {
> +    description = "Native GTK Twitter client for the Linux desktop";
> +    longDescription = "Cawbird is a modern, easy and fun Twitter client. Fork of the discontinued Corebird.";
> +    homepage = https://corebird.baedert.org/;
> +    license = stdenv.lib.licenses.gpl3;
> +    platforms = stdenv.lib.platforms.linux;
> +    maintainers = with stdenv.lib.maintainers; [ jonafato schmittlauch ];

```suggestion
    maintainers = with maintainers; [ jonafato schmittlauch ];
```
