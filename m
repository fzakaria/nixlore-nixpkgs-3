From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-lua: init at 1.7.0
Date: Sat, 09 Feb 2019 01:43:54 +0000
Message-ID: <54343.rc255281642@nixpkgs.nixlore.dev>
In-Reply-To: <54343.rc254976142@nixpkgs.nixlore.dev>
References: <54343@nixpkgs.nixlore.dev> <54343.rc254976142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54343#discussion_r255281642
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/z-lua/default.nix b/pkgs/tools/misc/z-lua/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  dontBuild = true;
> +
> +  buildInputs = [ lua ];
> +
> +  postPatch = ''
> +    patchShebangs z.lua

updated, thanks!
