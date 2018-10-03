From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: init at 1.1.4
Date: Wed, 03 Oct 2018 02:33:13 +0000
Message-ID: <47694.rc222166433@nixpkgs.nixlore.dev>
In-Reply-To: <47694.patch.f14c0b4610b1@nixpkgs.nixlore.dev>
References: <47694@nixpkgs.nixlore.dev> <47694.patch.f14c0b4610b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47694#discussion_r222166433
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +        - LADSPA - set of plugins for Linux Audio Developer's Simple Plugin API
> +        - LV2 - set of plugins and UIs for Linux Audio Developer's Simple Plugin API (LADSPA) version 2
> +        - LinuxVST - set of plugins and UIs for Steinberg's VST 2.4 format ported on GNU/Linux Platform
> +        - JACK - Standalone versions for JACK Audio connection Kit with UI
> +
> +        Contains the following plugins:
> +
> +        - Limiter Mono - Begrenzer Mono

any particular reason for the German translations?
