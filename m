From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxkit: 2017-07-08 -> v0.6
Date: Sun, 24 Feb 2019 05:08:45 +0000
Message-ID: <52059.rc259603821@nixpkgs.nixlore.dev>
In-Reply-To: <52059.patch.4029ac9b11cb@nixpkgs.nixlore.dev>
References: <52059@nixpkgs.nixlore.dev> <52059.patch.4029ac9b11cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52059#discussion_r259603821
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/linuxkit/default.nix b/pkgs/development/tools/misc/linuxkit/default.nix
> @@ -2,28 +2,29 @@
> [...]
> +  rev = "10f07ca1624102de3c2d93da7792be5528c32022";
>  
>    goPackagePath = "github.com/linuxkit/linuxkit";
>  
>    src = fetchFromGitHub {
>      owner = "linuxkit";
>      repo = "linuxkit";
>      inherit rev;

```suggestion
    rev = "v${version}";
```
