From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Thu, 31 Dec 2026 14:05:10 +0000
Message-ID: <607250.rc5109777050@nixpkgs.nixlore.dev>
In-Reply-To: <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5109777050
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231140510.NxuWHDLGHdsj5e7wJC3ROpMw8UDOCeMk-dzUmM9r-k4@z>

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

Also, would you be open to having me as a co-maintainer? I'd be interested in helping maintain this package going forward.
