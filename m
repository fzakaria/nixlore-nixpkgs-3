From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: init at 2019.5
Date: Tue, 18 Jun 2019 20:41:16 +0000
Message-ID: <63420.rc295018330@nixpkgs.nixlore.dev>
In-Reply-To: <63420.r251308863@nixpkgs.nixlore.dev>
References: <63420@nixpkgs.nixlore.dev> <63420.r251308863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63420#discussion_r295018330
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/default.nix b/pkgs/applications/networking/mullvad/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    sha256 = "542a93521906cd5e97075c9f3e9088c19562b127556a3de151e25bc66b11fe0b";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +    makeWrapper
> +    gobject-introspection

```suggestion
```

Not sure what this would be needed for other than a `wrapGAppsHook` wrapper.
