From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update wine{unstable,staging,mono,winetricks}
Date: Wed, 03 Apr 2019 01:52:41 +0000
Message-ID: <58506.rc271555069@nixpkgs.nixlore.dev>
In-Reply-To: <58506.patch.b4850a93717a@nixpkgs.nixlore.dev>
References: <58506@nixpkgs.nixlore.dev> <58506.patch.b4850a93717a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58506#discussion_r271555069
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
> @@ -31,33 +31,33 @@ in rec {
> [...]
>      inherit (stable) mono gecko32 gecko64;
>    };
>  
>    staging = fetchFromGitHub rec {
>      # https://github.com/wine-staging/wine-staging/releases
>      inherit (unstable) version;
> -    sha256 = "1dhv6y60g64bj3kgfknbfzxfzmy686dh7svxlvi4lfis2faikxmk";
> +    sha256 = "1pk0p37p2pbdsikj6987pg70f9a5n2ki8vnhcj4ngh1rhg6iqgyw";

```suggestion
    sha256 = "18xpha7nl3jg7c24cgbncciyyqqb6svsyfp1xk81993wnl6r8abs";
```
