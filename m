From: "yeetologist" <yeetologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Thu, 31 Dec 2026 17:17:37 +0000
Message-ID: <607250.rc5111222661@nixpkgs.nixlore.dev>
In-Reply-To: <607250.rc5109777050@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.rc5109777050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5111222661
X-GitHub-Login: yeetologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Download manager with torrents, video downloads, and browser integration";
> +    homepage = "https://misterdownloadmanager.com";
> +    changelog = "https://github.com/anefzaoui/misterdownloadmanager/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ yeetologist ];

Done, thanks for the help
