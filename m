From: "yaaaarn" <yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degoog: init at 1.3.0
Date: Fri, 25 Dec 2026 04:46:03 +0000
Message-ID: <598221.rc5052612177@nixpkgs.nixlore.dev>
In-Reply-To: <598221.patch.00ab398a5c7e@nixpkgs.nixlore.dev>
References: <598221@nixpkgs.nixlore.dev> <598221.patch.00ab398a5c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598221#discussion_r5052612177
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225044603.M6T88IqbLmfLcsGFA24Y6ianoN9USlu53TLvlIQUxDg@z>

> diff --git a/pkgs/by-name/de/degoog/package.nix b/pkgs/by-name/de/degoog/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--generate-lockfile" ];
> +  };
> +
> +  meta = {
> +    description = "Search engine aggregator with a comprehensive plugin/extension system";

Maybe change to "Search engine aggregator with a plugin system" or something adjacent?
