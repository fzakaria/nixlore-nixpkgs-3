From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Provide all the binaries needed by the vim-go plugin
Date: Sun, 04 Nov 2018 17:16:54 +0000
Message-ID: <49669.rc230597144@nixpkgs.nixlore.dev>
In-Reply-To: <49669.patch.e09e5297d3cf@nixpkgs.nixlore.dev>
References: <49669@nixpkgs.nixlore.dev> <49669.patch.e09e5297d3cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49669#discussion_r230597144
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -9,6 +9,12 @@
>  , languagetool
>  , Cocoa, CoreFoundation, CoreServices
>  , buildVimPluginFrom2Nix
> +
> +# vim-go denpencies

```suggestion
# vim-go dependencies
```
