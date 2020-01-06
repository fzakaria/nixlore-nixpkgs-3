From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runelite: 1.6.0 -> 2.0.0
Date: Mon, 06 Jan 2020 13:20:53 +0000
Message-ID: <74136.rc363289733@nixpkgs.nixlore.dev>
In-Reply-To: <74136.patch.f930613999f0@nixpkgs.nixlore.dev>
References: <74136@nixpkgs.nixlore.dev> <74136.patch.f930613999f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74136#discussion_r363289733
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
> @@ -1,17 +1,17 @@
> [...]
>    src = fetchurl {
>      url = "https://github.com/runelite/launcher/releases/download/${version}/RuneLite.jar";
> -    sha256 = "0q2xx0wrnlg5mrv8nnmnh300r8mqfm8k2p028m7mr09kn18xvkzx";
> +    sha256 = "0q0x8g43ggkvp5fgnymgygx59xfhnyyrhpi6ha333gqg97rr0rvw";
>    };
>  
>    icon = fetchurl {
>      url = "https://github.com/runelite/runelite/raw/master/runelite-client/src/main/resources/runelite.png";

would you mind updating the url to use the tag url?
```suggestion
     url = "https://github.com/runelite/runelite/raw/${version}/runelite-client/src/main/resources/runelite.png";
```
