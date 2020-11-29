From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4b-tool: init at 0.4.2
Date: Sun, 29 Nov 2020 04:58:07 +0000
Message-ID: <87957.rc532155839@nixpkgs.nixlore.dev>
In-Reply-To: <87957.patch.05714b0165d9@nixpkgs.nixlore.dev>
References: <87957@nixpkgs.nixlore.dev> <87957.patch.05714b0165d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87957#discussion_r532155839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/m4b-tool/default.nix b/pkgs/tools/audio/m4b-tool/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "0.4.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/sandreas/m4b-tool/releases/download/v.0.4.2/m4b-tool.phar";
> +    sha256 = "36b40a4867883688605597133f2055bb95ec964ff51be7bd30a3d18b25511e94";
> +  };
> +
> +  phases = [ "installPhase" ];

```suggestion
```

Please do not overwrite phases.
