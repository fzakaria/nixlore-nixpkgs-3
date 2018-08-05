From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hylafaxplus
Date: Sun, 05 Aug 2018 14:40:59 +0000
Message-ID: <44496.rc207738773@nixpkgs.nixlore.dev>
In-Reply-To: <44496.patch.12fa95f2d696@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev> <44496.patch.12fa95f2d696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496#discussion_r207738773
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
> @@ -0,0 +1,364 @@
> [...]
> +        Additional shell code that is executed within the
> +        spooling area directory right after its setup.
> +      '';
> +    };
> +
> +    faxcron.enable.spoolInit = mkEnableOption ''
> +      Purge old files from the spooling area with
> +      `faxcron`

The docbook equivalent, would be `<literal>faxcron</literal>`
