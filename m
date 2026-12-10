From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add blender-nvim, nui-components-nvim and nvim-dap-repl-highlights
Date: Thu, 10 Dec 2026 20:09:14 +0000
Message-ID: <600468.rc4878504445@nixpkgs.nixlore.dev>
In-Reply-To: <600468.patch.e4c143dc6dd4@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev> <600468.patch.e4c143dc6dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468#discussion_r4878504445
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210200914.ht204W2MakPa-Nk-jrJ-7_geEBzMlmrVQCiR_jI5L2s@z>

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -12535,6 +12549,20 @@ final: prev: {
>      meta.hydraPlatforms = [ ];
>    };
>  
> +  nui-components-nvim = buildVimPlugin {

This plugin also depends on `nui-nvim`
