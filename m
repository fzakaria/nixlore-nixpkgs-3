From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add blender-nvim, nui-components-nvim and nvim-dap-repl-highlights
Date: Thu, 10 Dec 2026 20:06:15 +0000
Message-ID: <600468.rc4878467181@nixpkgs.nixlore.dev>
In-Reply-To: <600468.patch.e4c143dc6dd4@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev> <600468.patch.e4c143dc6dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468#discussion_r4878467181
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210200615.JizCRfaFD-Z4PEk6fGhs0f7CtgNm-UOYII9vVrfSXEE@z>

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3351,6 +3351,15 @@ assertNoAdditions {
>      dependencies = [ self.nvim-dap ];
>    };
>  
> +  nvim-dap-repl-highlights = super.nvim-dap-repl-highlights.overrideAttrs (old: {

```suggestion
  nvim-dap-repl-highlights = super.nvim-dap-repl-highlights.overrideAttrs {
```
