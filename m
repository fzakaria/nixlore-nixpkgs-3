From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arver: init at 1.5.0
Date: Mon, 28 Dec 2026 02:54:43 +0000
Message-ID: <576570.rc5069922255@nixpkgs.nixlore.dev>
In-Reply-To: <576570.patch.b623ed7bb01f@nixpkgs.nixlore.dev>
References: <576570@nixpkgs.nixlore.dev> <576570.patch.b623ed7bb01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576570#discussion_r5069922255
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arver/package.nix b/pkgs/by-name/ar/arver/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "1.5.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "arcctgx";
> +    repo = "ARver";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-bIvjZ2fR/JeEXMVYOgAP2XkwFXn/zzS3hFz/5cgkuJg=";

```suggestion
    hash = "sha256-bIvjZ2fR/JeEXMVYOgAP2XkwFXn/zzS3hFz/5cgkuJg=";
```
