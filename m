From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix redirected urls (again)
Date: Wed, 25 Mar 2020 20:15:42 +0000
Message-ID: <82993.rc398140735@nixpkgs.nixlore.dev>
In-Reply-To: <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
References: <82993@nixpkgs.nixlore.dev> <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82993#discussion_r398140735
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/traverso/default.nix b/pkgs/applications/audio/traverso/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation {
>  
>    meta = with stdenv.lib; {
>      description = "Cross-platform multitrack audio recording and audio editing suite";
> -    homepage = http://traverso-daw.org/;
> +    homepage = https://traverso-daw.org/;

```suggestion
    homepage = "https://traverso-daw.org/";
```
