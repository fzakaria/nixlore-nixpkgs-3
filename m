From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Gramps Web packages
Date: Fri, 25 Sep 2026 15:48:43 +0000
Message-ID: <566475.rc4106211567@nixpkgs.nixlore.dev>
In-Reply-To: <566475.rc4103399689@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.rc4103399689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4106211567
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925154843.nL9Sfc3I9TN18U6_aeDhyd-nP9qYaQ3Q_tRuqose0ew@z>

> diff --git a/pkgs/by-name/gr/gramps-webapi/package.nix b/pkgs/by-name/gr/gramps-webapi/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  pythonImportsCheck = [ "gramps_webapi" ];
> +
> +  meta = {
> +    description = "RESTful web API for Gramps, the backend of Gramps Web";
> +    homepage = "https://www.grampsweb.org/";
> +    changelog = "https://github.com/gramps-project/gramps-web-api/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ anthonyroussel ];

Added you to maintainer list for the mentioned packages as requested.
