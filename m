From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.6
Date: Fri, 18 Dec 2026 16:21:46 +0000
Message-ID: <603606.rc4980116438@nixpkgs.nixlore.dev>
In-Reply-To: <603606.rc4979497735@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.rc4979497735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4980116438
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162146.8lFSDuWu2cJMW7exY_W3rUp4V1RjKKdsqW8Ey2hoQuU@z>

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -1,227 +1,360 @@
> [...]
> -  inherit (opencode)
> -    version
> -    src
> -    bunDeps
> -    ;
> +  # These values are pinned in packages/desktop/crates/terminal/build_support.rs and build.rs.
> +  # They are duplicated here because the upstream source is fetched as a fixed-output derivation.
> +  ghosttyVersion = "1.4.0-main+83fb956";

I agree with you. Thanks for the suggestions!
