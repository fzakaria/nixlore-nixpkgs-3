From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degoog: init at 1.3.0
Date: Fri, 25 Dec 2026 04:53:43 +0000
Message-ID: <598221.rc5052660286@nixpkgs.nixlore.dev>
In-Reply-To: <598221.rc5052637062@nixpkgs.nixlore.dev>
References: <598221@nixpkgs.nixlore.dev> <598221.rc5052637062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598221#discussion_r5052660286
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/degoog/package.nix b/pkgs/by-name/de/degoog/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    description = "Search engine aggregator with a comprehensive plugin/extension system";
> +    homepage = "https://github.com/degoog-org/degoog";
> +    license = lib.licenses.agpl3Only;
> +    mainProgram = "degoog";
> +    maintainers = with lib.maintainers; [
> +      cybardev
> +    ];
> +    platforms = with lib.platforms; linux ++ darwin;

cuz I can only guarantee linux and darwin, not all the stuff listed here:
https://github.com/NixOS/nixpkgs/blob/1a3da38144e84d1b634b3693e7be72c2b216bda2/lib/systems/inspect.nix#L354-L361
