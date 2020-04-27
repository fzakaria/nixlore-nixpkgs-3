From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespot: init a 0.1.1
Date: Mon, 27 Apr 2020 10:08:35 +0000
Message-ID: <86105.rc415683435@nixpkgs.nixlore.dev>
In-Reply-To: <86105.patch.cf2b67e78038@nixpkgs.nixlore.dev>
References: <86105@nixpkgs.nixlore.dev> <86105.patch.cf2b67e78038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86105#discussion_r415683435
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19935,6 +19935,12 @@ in
>  
>    leftwm = callPackage ../applications/window-managers/leftwm { };
>  
> +  librespot = call ../applications/audio/librespot {

```suggestion
  librespot = callPackage ../applications/audio/librespot {
```
