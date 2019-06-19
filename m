From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: init at 2019.5
Date: Wed, 19 Jun 2019 09:00:19 +0000
Message-ID: <63420.rc295192029@nixpkgs.nixlore.dev>
In-Reply-To: <63420.patch.1a94bc5d73d8@nixpkgs.nixlore.dev>
References: <63420@nixpkgs.nixlore.dev> <63420.patch.1a94bc5d73d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63420#discussion_r295192029
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14347,6 +14347,8 @@ in
>  
>    morty = callPackage ../servers/web-apps/morty { };
>  
> +  mullvad = callPackage ../applications/networking/mullvad { };

```suggestion
  mullvad-vpn = callPackage ../applications/networking/mullvad-vpn { };
```

You'll need to rename the actual directory as well.
