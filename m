From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: 0.40.7 -> 0.42.1
Date: Wed, 29 Apr 2020 15:40:33 +0000
Message-ID: <86192.rc417415252@nixpkgs.nixlore.dev>
In-Reply-To: <86192.patch.3ed9beca2b97@nixpkgs.nixlore.dev>
References: <86192@nixpkgs.nixlore.dev> <86192.patch.3ed9beca2b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86192#discussion_r417415252
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -573,6 +573,7 @@ mapAliases ({
>    transmission_gtk = transmission-gtk; # added 2018-01-06
>    transmission_remote_gtk = transmission-remote-gtk; # added 2018-01-06
>    transporter = throw "transporter has been removed. It was archived upstream, so it's considered abandoned.";
> +  trilium = throw "trilium has been removed. Please use trilium-desktop instead.";

```suggestion
  trilium = throw "trilium has been removed. Please use trilium-desktop instead."; # added 2020-04-29
```

I know the attribute just above doesn't do this, but it would be nice to be relatively uniform with the rest of  the file.
