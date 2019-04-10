From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxx: 1.1.0 -> 2.0.1
Date: Wed, 10 Apr 2019 22:06:04 +0000
Message-ID: <59188.rc274183006@nixpkgs.nixlore.dev>
In-Reply-To: <59188.patch.1a4072e90f8f@nixpkgs.nixlore.dev>
References: <59188@nixpkgs.nixlore.dev> <59188.patch.1a4072e90f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59188#discussion_r274183006
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/maxx/default.nix b/pkgs/desktops/maxx/default.nix
> @@ -81,7 +73,7 @@ in stdenv.mkDerivation {
>      homepage = http://www.maxxinteractive.com;

```suggestion
    homepage = http://maxxdesktop.arcadedaydream.com;
```
