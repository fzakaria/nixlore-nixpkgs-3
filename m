From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimshot: init at 2020-05-08
Date: Fri, 15 May 2020 10:29:44 +0000
Message-ID: <87831.rc425711975@nixpkgs.nixlore.dev>
In-Reply-To: <87831.rc425703613@nixpkgs.nixlore.dev>
References: <87831@nixpkgs.nixlore.dev> <87831.rc425703613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87831#discussion_r425711975
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/grimshot/default.nix b/pkgs/tools/graphics/grimshot/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  buildInputs = [
> +    sway-unwrapped
> +    wl-clipboard
> +    libnotify
> +    slurp
> +    grim
> +    jq
> +  ];

it makes sure the runtime dependencies are present at runtime?
