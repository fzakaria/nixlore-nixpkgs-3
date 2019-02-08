From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [18.09] Keybase updates
Date: Fri, 08 Feb 2019 12:27:43 +0000
Message-ID: <55429.rc255055128@nixpkgs.nixlore.dev>
In-Reply-To: <55429.patch.1e00feaa4a3c@nixpkgs.nixlore.dev>
References: <55429@nixpkgs.nixlore.dev> <55429.patch.1e00feaa4a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55429#discussion_r255055128
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
> @@ -1,22 +1,20 @@
> [...]
>    dontRenameImports = true;
>  
> -  src = fetchFromGitHub {
> -    owner  = "keybase";
> -    repo   = "client";
> -    rev    = "v${version}";
> -    sha256 = "1gfxnqzs8msxmykg1zrhrrl2slmb29gl7b8s4m2g44zxaj91gfi9";
> +  src = fetchurl {

why this change?
