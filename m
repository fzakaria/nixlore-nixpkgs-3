From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sat, 04 May 2019 15:37:02 +0000
Message-ID: <60198.rc280985610@nixpkgs.nixlore.dev>
In-Reply-To: <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r280985610
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ptlib/default.nix b/pkgs/development/libraries/ptlib/default.nix
> @@ -37,6 +38,7 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      description = "Portable Tools from OPAL VoIP";
>      maintainers = [ maintainers.raskin ];
> +    homepage = "https://github.com/PeteDavidson/ptlib";

```suggestion
    homepage = "http://www.opalvoip.org/";
```
