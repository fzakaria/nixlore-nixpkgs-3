From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets_3_4: init at 3.4.0
Date: Tue, 15 Dec 2026 22:06:08 +0000
Message-ID: <602109.rc4937560040@nixpkgs.nixlore.dev>
In-Reply-To: <602109.patch.adc22ca86e5b@nixpkgs.nixlore.dev>
References: <602109@nixpkgs.nixlore.dev> <602109.patch.adc22ca86e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602109#discussion_r4937560040
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wx/wxwidgets_3_4/package.nix b/pkgs/by-name/wx/wxwidgets_3_4/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +    libxtst
> +    libxxf86vm
> +    libnotify # wxNotificationMessage backend
> +    libsecret # wxSecretStore backend
> +    libxkbcommon # proper key codes in key events
> +    xorgproto
> +  ]
> +  ++ lib.optional withMesa libGLU

libGLU seems unused, does this build option still work?
