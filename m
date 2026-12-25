From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degoog: init at 1.3.0
Date: Fri, 25 Dec 2026 05:10:31 +0000
Message-ID: <598221.rc5052747759@nixpkgs.nixlore.dev>
In-Reply-To: <598221.rc5052612177@nixpkgs.nixlore.dev>
References: <598221@nixpkgs.nixlore.dev> <598221.rc5052612177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598221#discussion_r5052747759
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

https://github.com/NixOS/nixpkgs/blob/87960de1344f6f8989b615fe883d8096955c6538/pkgs/README.md?plain=1#L506-L507
Ok, point taken.
