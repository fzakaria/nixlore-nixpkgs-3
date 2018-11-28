From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-reparent: init at 2018-11-27
Date: Wed, 28 Nov 2018 02:40:13 +0000
Message-ID: <51157.rc236923381@nixpkgs.nixlore.dev>
In-Reply-To: <51157.rc236921398@nixpkgs.nixlore.dev>
References: <51157@nixpkgs.nixlore.dev> <51157.rc236921398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51157#discussion_r236923381
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-reparent/default.nix b/pkgs/applications/version-management/git-and-tools/git-reparent/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -Dpm755 -D git-reparent $out/bin/git-reparent

fixed
