From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numix-icon-theme{,circle,square} update to version 17-12-25
Date: Thu, 28 Dec 2017 11:19:56 +0000
Message-ID: <33080.rc158930544@nixpkgs.nixlore.dev>
In-Reply-To: <33080.rc158922954@nixpkgs.nixlore.dev>
References: <33080@nixpkgs.nixlore.dev> <33080.rc158922954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33080#discussion_r158930544
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/numix-icon-theme-circle/default.nix b/pkgs/data/icons/numix-icon-theme-circle/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>      owner = "numixproject";
>      repo = package-name;
>      rev = version;
> -    sha256 = "14ck07j9v0yh8ky191sa3xxi4qh7bbg84i8jijy3kbjcx9s0zl8a";
> +    sha256 = "10sn2w9xzmh7arbw0vn516p9nfym1bs8bf7i8zzvz7y09s61lkxh";

I think is is correct:

```
$ nix-prefetch-url -A numix-icon-theme-circle.src
downloading ‘https://github.com/numixproject/numix-icon-theme-circle/archive/17-12-25.tar.gz’... [1301/0 KiB, 421.7 KiB/s]
unpacking...
path is ‘/nix/store/p7wwnan59nh26b63nlna4v33lw7v3bfy-source’
10sn2w9xzmh7arbw0vn516p9nfym1bs8bf7i8zzvz7y09s61lkxh
```
