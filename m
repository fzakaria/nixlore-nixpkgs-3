From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomacro: 2.7-unstable-2024-01-07 -> 2.7-unstable-2026-12-13
Date: Wed, 09 Dec 2026 02:05:21 +0000
Message-ID: <532222.rc4850576901@nixpkgs.nixlore.dev>
In-Reply-To: <532222.patch.ec5b5a99cc85@nixpkgs.nixlore.dev>
References: <532222@nixpkgs.nixlore.dev> <532222.patch.ec5b5a99cc85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532222#discussion_r4850576901
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209020521.MIffJtACZIXG3wS12Y5epFUJHzWUuTT8TRjh5i9WU3I@z>

> diff --git a/pkgs/by-name/go/gomacro/package.nix b/pkgs/by-name/go/gomacro/package.nix
> @@ -4,7 +4,7 @@
>    fetchFromGitHub,
>  }:
>  
> -buildGoModule {
> +buildGoModule (finalAttrs: {
>    pname = "gomacro";
>    version = "2.7-unstable-2024-01-07";

```suggestion
  version = "2.7-unstable-2026-09-01";
```
