From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tagstudio: init at 9.6.4
Date: Mon, 21 Dec 2026 01:29:07 +0000
Message-ID: <599571.rc4996109826@nixpkgs.nixlore.dev>
In-Reply-To: <599571.patch.2130cd568afd@nixpkgs.nixlore.dev>
References: <599571@nixpkgs.nixlore.dev> <599571.patch.2130cd568afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599571#discussion_r4996109826
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221012907.kizi3VF6RuE25QLJW_xDuTPTvSrsngpz74b90Hb0ms0@z>

> diff --git a/pkgs/by-name/ta/tagstudio/package.nix b/pkgs/by-name/ta/tagstudio/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +  pythonImportsCheck = [ "tagstudio" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "User-focused photo and file management system built around tags";
> +    homepage = "https://docs.tagstud.io/";
> +    downloadPage = "https://github.com/TagStudioDev/TagStudio";

```suggestion
```
