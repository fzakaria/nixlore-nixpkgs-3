From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Wed, 11 Sep 2019 09:29:09 +0000
Message-ID: <68453.rc323144456@nixpkgs.nixlore.dev>
In-Reply-To: <68453.patch.6309561d3970@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev> <68453.patch.6309561d3970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#discussion_r323144456
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/chunga.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/chunga.nix
> @@ -3,7 +3,7 @@ args @ { fetchurl, ... }:
>    baseName = ''chunga'';
>    version = ''20180131-git'';
>  
> -  description = '''';
> +  description = ''System lacks description'';

I'm guessing this was generated. But maybe we could back out this and similar changes so the diff is smaller.
