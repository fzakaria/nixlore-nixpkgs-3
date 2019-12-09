From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 17:02:46 +0000
Message-ID: <75328.rc355568819@nixpkgs.nixlore.dev>
In-Reply-To: <75328.patch.8b8458ade5e0@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev> <75328.patch.8b8458ade5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#discussion_r355568819
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21491,7 +21491,7 @@ in
>      inherit (gnome2) libIDL;
>      inherit (rustPackages_1_38_0) cargo rustc;
>      libpng = libpng_apng;
> -    enableGTK3 = true;

any reason for breaking this here? (I am not opposed)
