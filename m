From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Gramps Web packages
Date: Mon, 19 Oct 2026 12:21:32 +0000
Message-ID: <566475.rc4313738378@nixpkgs.nixlore.dev>
In-Reply-To: <566475.rc4103448417@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.rc4103448417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4313738378
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019122132.tm-C793jlo-CzpdM5LWF3UIIB3kKNd9an1BcHK1zAds@z>

> diff --git a/pkgs/by-name/gr/gramps-web/package.nix b/pkgs/by-name/gr/gramps-web/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Open source online genealogy system, the frontend of Gramps Web";
> +    homepage = "https://www.grampsweb.org/";
> +    changelog = "https://github.com/gramps-project/gramps-web/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;

Changed to agpl3Plus as stated by the upstream maintainer
