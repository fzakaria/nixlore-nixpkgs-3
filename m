From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Wed, 09 Oct 2019 09:42:32 +0000
Message-ID: <70754.rc332920775@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.d6c2235cf4df@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.d6c2235cf4df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r332920775
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kaccounts-integration.nix b/pkgs/applications/kde/kaccounts-integration.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Small system to administer web accounts for the sites and services across the KDE desktop";
> +    homepage = https://github.com/KDE/kaccounts-integration;
> +    platforms = platforms.linux;
> +
> +    license = with licenses; [
> +      gpl2
> +      lgpl2.1

```suggestion
      lgpl21
```
