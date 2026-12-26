From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livedl: fix version
Date: Sat, 26 Dec 2026 17:59:34 +0000
Message-ID: <606068.rc5062029454@nixpkgs.nixlore.dev>
In-Reply-To: <606068.patch.332a7888accc@nixpkgs.nixlore.dev>
References: <606068@nixpkgs.nixlore.dev> <606068.patch.332a7888accc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606068#discussion_r5062029454
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226175934.uRdA_aDVe_E8z9P4OueQMAiiWRonlRnlVzq-dHKZ4ek@z>

> diff --git a/pkgs/by-name/li/livedl/package.nix b/pkgs/by-name/li/livedl/package.nix
> @@ -6,7 +6,7 @@
>  
>  buildGoModule {
>    pname = "livedl";
> -  version = "unstable-2021-05-16";
> +  version = "20181215.35-unstable-2021-05-16";

Per https://github.com/NixOS/nixpkgs/blob/a325b4f5c4a70eeae28b69b26a8995dd10a862a3/pkgs/README.md?plain=1#L484:


```suggestion
  version = "0-unstable-2021-05-16";
```
