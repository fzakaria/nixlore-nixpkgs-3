From: "yaaaarn" <yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degoog: init at 1.3.0
Date: Fri, 25 Dec 2026 04:44:36 +0000
Message-ID: <598221.rc5052604592@nixpkgs.nixlore.dev>
In-Reply-To: <598221.patch.00ab398a5c7e@nixpkgs.nixlore.dev>
References: <598221@nixpkgs.nixlore.dev> <598221.patch.00ab398a5c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598221#discussion_r5052604592
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225044436.vML-ewU2XAzb3AZmZZER9F2ZayzHpx7G0KTmomOc91A@z>

> diff --git a/pkgs/by-name/de/degoog/package.nix b/pkgs/by-name/de/degoog/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--generate-lockfile" ];
> +  };
> +
> +  meta = {
> +    description = "Search engine aggregator with a comprehensive plugin/extension system";
> +    homepage = "https://github.com/degoog-org/degoog";

I'd recommend adding a changelog entry aswell.
