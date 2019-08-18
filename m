From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] github-desktop: add GitHub Desktop to NixOS
Date: Sun, 18 Aug 2019 00:52:28 +0000
Message-ID: <53637.rc314964536@nixpkgs.nixlore.dev>
In-Reply-To: <53637.patch.678f590cae19@nixpkgs.nixlore.dev>
References: <53637@nixpkgs.nixlore.dev> <53637.patch.678f590cae19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53637#discussion_r314964536
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Desktop client for GitHub";
> +    homepage = "https://github.com/desktop/desktop/issues/1525";
> +    license = stdenv.lib.licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = [ stdenv.lib.maintainers.ghuntley ];

```suggestion
    maintainers = with maintainers; [ ghuntley ];
```
