From: "gjabell" <gjabell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/vimPlugins: add plugins + update
Date: Sun, 03 Nov 2019 22:49:45 +0000
Message-ID: <72241.rc341877839@nixpkgs.nixlore.dev>
In-Reply-To: <72241.rc341812976@nixpkgs.nixlore.dev>
References: <72241@nixpkgs.nixlore.dev> <72241.rc341812976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72241#discussion_r341877839
X-GitHub-Login: gjabell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -91,6 +91,18 @@ self: super: {
>      };
>    };
>  
> +  # do not auto-update this one, as the name clashes with calendar-vim

Ah, gotcha. I can look into that, seems like it would be a useful feature to have. Would it be best to put this PR on hold and merge that in separately?
