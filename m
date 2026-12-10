From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add blender-nvim, nui-components-nvim and nvim-dap-repl-highlights
Date: Thu, 10 Dec 2026 20:08:57 +0000
Message-ID: <600468.rc4878500730@nixpkgs.nixlore.dev>
In-Reply-To: <600468.patch.e4c143dc6dd4@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev> <600468.patch.e4c143dc6dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468#discussion_r4878500730
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210200857.4gBcWc6YykblirMAI2rWc_7Ehas42HJMoMxb8FSeai8@z>

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1819,6 +1819,20 @@ final: prev: {
>      meta.hydraPlatforms = [ ];
>    };
>  
> +  blender-nvim = buildVimPlugin {

This plugin also depends on `nui-nvim` and `nui-components-nvim`
