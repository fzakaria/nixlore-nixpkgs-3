From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki-mcp-server: init at 0.22.0
Date: Tue, 01 Dec 2026 23:03:05 +0000
Message-ID: <575651.rc4762275657@nixpkgs.nixlore.dev>
In-Reply-To: <575651.patch.9c92ce5e8011@nixpkgs.nixlore.dev>
References: <575651@nixpkgs.nixlore.dev> <575651.patch.9c92ce5e8011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575651#discussion_r4762275657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201230305.mO992m1enGyw0FuTFqk_ITEA3Opk_h90V_kWJLTXlAg@z>

> diff --git a/pkgs/by-name/me/mediawiki-mcp-server/package.nix b/pkgs/by-name/me/mediawiki-mcp-server/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "ProfessionalWiki";
> +    repo = "MediaWiki-MCP-Server";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-0WV3J7yA33ajH5BtvX7uEndRUEnooJQU2oGiWYtKcbQ=";
> +  };
> +
> +  nativeBuildInputs = [
> +    jq # needed for preBuild

```suggestion
    jq
```
that is obvious
