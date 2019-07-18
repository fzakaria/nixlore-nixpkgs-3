From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw-tes3mp: 0.7.0-alpha -> 2019-06-09
Date: Thu, 18 Jul 2019 11:08:17 +0000
Message-ID: <64587.rc304859771@nixpkgs.nixlore.dev>
In-Reply-To: <64587.patch.f2e47a23547e@nixpkgs.nixlore.dev>
References: <64587@nixpkgs.nixlore.dev> <64587.patch.f2e47a23547e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64587#discussion_r304859771
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/tes3mp.nix b/pkgs/games/openmw/tes3mp.nix
> @@ -1,102 +1,72 @@
> [...]
> +    '';
> +  });
> +  coreScripts = fetchFromGitHub {
>      owner = "TES3MP";
>      repo = "CoreScripts";
> -    rev = "1e9f69f98051b2639b18203f989ffbd0a4b427ea";
> -    sha256 = "03ysi7rh0k78kv4slvmkxpymxvdpr8b6hwr1lvjdgq7rq0ljy0lg";
> +    rev = "71e15fa3b1d5131b6607ba1589f41c06672ce376";

Same, let's leave a comment there.
