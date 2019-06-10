From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: init at 1.12.0
Date: Mon, 10 Jun 2019 10:05:52 +0000
Message-ID: <62753.rc291952622@nixpkgs.nixlore.dev>
In-Reply-To: <62753.rc291952114@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev> <62753.rc291952114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753#discussion_r291952622
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/ledger-live-desktop/default.nix b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  buildInputs = [ appimage-run ];
> +
> +  unpackPhase = ":";
> +
> +  installPhase = ''
> +    runHook preInstall

looks good
