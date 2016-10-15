From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaarli: init at 0.7.0
Date: Sat, 15 Oct 2016 19:45:57 +0000
Message-ID: <19491.rc83539016@nixpkgs.nixlore.dev>
In-Reply-To: <19491.patch.02cf55159c76@nixpkgs.nixlore.dev>
References: <19491@nixpkgs.nixlore.dev> <19491.patch.02cf55159c76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19491#discussion_r83539016
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/shaarli/default.nix b/pkgs/servers/web-apps/shaarli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "Shaarli";
> +    rev = "v${version}";
> +    sha256 = "00kckvb8k2ar9m23y4fg2c1wdk4xlxxcmikhk811ykvi2ap3zkxq";
> +  };
> +
> +  phpConfig = writeText "config.php" ''
> +  <?php
> +    return require(getenv('SHAARLI_CONFIG'));

Could add your example from the pull request here?
