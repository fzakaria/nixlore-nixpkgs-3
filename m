From: "NotHr" <NotHr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 16:00:12 +0000
Message-ID: <598685.rc4948933934@nixpkgs.nixlore.dev>
In-Reply-To: <598685.rc4948003377@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.rc4948003377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4948933934
X-GitHub-Login: NotHr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216160012.ZBddXrR4egb303lKiYkuzfJXG-9LgEryQfGU96-scLw@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "-s"
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.installMethod=nix"
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

Removed it.
