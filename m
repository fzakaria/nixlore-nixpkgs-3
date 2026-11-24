From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karere: 3.1.1 -> 4.6.3
Date: Tue, 24 Nov 2026 15:58:31 +0000
Message-ID: <592630.rc4682765828@nixpkgs.nixlore.dev>
In-Reply-To: <592630.patch.cadad4263b30@nixpkgs.nixlore.dev>
References: <592630@nixpkgs.nixlore.dev> <592630.patch.cadad4263b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592630#discussion_r4682765828
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124155831._YwHCkD9XQ4qrAiTm_n50eHh5BcxNHW9PC1-4m2_oBk@z>

> diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
> @@ -50,34 +110,42 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  };
>  
>    meta = {
>      description = "Gtk4 Whatsapp client";
>      homepage = "https://github.com/tobagin/karere";
>      changelog = "https://github.com/tobagin/karere/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> -    license = lib.licenses.gpl3Only;
> +    license = lib.licenses.gpl3Plus;

https://github.com/tobagin/karere/blob/aa9f6421bbfe9fc54468f8bcd5df103010a95030/Cargo.toml#L7
