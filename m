From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: init at 1.1.4
Date: Wed, 03 Oct 2018 07:53:56 +0000
Message-ID: <47694.rc222214801@nixpkgs.nixlore.dev>
In-Reply-To: <47694.rc222166433@nixpkgs.nixlore.dev>
References: <47694@nixpkgs.nixlore.dev> <47694.rc222166433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47694#discussion_r222214801
X-GitHub-Login: magnetophon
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

That's copied from [the manual](http://lsp-plug.in/?page=manuals).
