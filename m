From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Tue, 28 May 2019 02:42:15 +0000
Message-ID: <62137.rc287912815@nixpkgs.nixlore.dev>
In-Reply-To: <62137.patch.6b9a6f29b7b3@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev> <62137.patch.6b9a6f29b7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#discussion_r287912815
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pygobject3
> +    python-vlc
> +  ];
> +
> +  meta = with lib; {
> +    description = "Pympress is a simple yet powerful PDF reader designed for dual-screen presentations.";
> +    license = licenses.gpl2;
> +    platforms = platforms.all;

> By default meta.platforms is set to the same value as the interpreter unless overridden otherwise.
