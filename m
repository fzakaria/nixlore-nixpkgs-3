From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zingo-pc: init at 3.1.1-210
Date: Sat, 15 Aug 2026 16:43:06 +0000
Message-ID: <541239.rc3789788607@nixpkgs.nixlore.dev>
In-Reply-To: <541239.patch.74112d48789a@nixpkgs.nixlore.dev>
References: <541239@nixpkgs.nixlore.dev> <541239.patch.74112d48789a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541239#discussion_r3789788607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260815164306.4fsUr_Wv985hvtGqv3anaVmeI7LSgdhbQLPXi6pm8l8@z>

> diff --git a/pkgs/by-name/zi/zingo-pc/package.nix b/pkgs/by-name/zi/zingo-pc/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +    cargoHash = "sha256-KQMTymNexaAkYWpBBCR9rlLCk6N3giIx1cAh29HSU/4=";
> +
> +    env.HOME = zcashParamsHome;
> +    env.XDG_DATA_HOME = zcashParamsHome;
> +
> +    # zingolib calls git to get some description
> +    nativeBuildInputs = [
> +      git

```suggestion
      gitMinimal
```
