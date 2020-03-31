From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uberwriter: renamed to apostrophe
Date: Tue, 31 Mar 2020 10:59:03 +0000
Message-ID: <83503.rc400822875@nixpkgs.nixlore.dev>
In-Reply-To: <83503.patch.db9a868fe6bd@nixpkgs.nixlore.dev>
References: <83503@nixpkgs.nixlore.dev> <83503.patch.db9a868fe6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83503#discussion_r400822875
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/apostrophe/default.nix b/pkgs/applications/editors/apostrophe/default.nix
> @@ -46,7 +45,7 @@ in stdenv.mkDerivation rec {
>    '';
>  
>    meta = with stdenv.lib; {
> -    homepage = http://uberwriter.github.io/uberwriter/;
> +    homepage = https://gitlab.gnome.org/somas/apostrophe;

```suggestion
    homepage = "https://gitlab.gnome.org/somas/apostrophe";
```
