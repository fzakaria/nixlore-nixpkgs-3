From: "vladdy" <vladdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 1.19.1 -> 1.19.4
Date: Thu, 05 Sep 2019 19:21:51 +0000
Message-ID: <68156.rc321438677@nixpkgs.nixlore.dev>
In-Reply-To: <68156.rc321413336@nixpkgs.nixlore.dev>
References: <68156@nixpkgs.nixlore.dev> <68156.rc321413336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68156#discussion_r321438677
X-GitHub-Login: vladdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -13,13 +13,13 @@ let
> [...]
> +  version = "19.1.4";
>  
>    goPackagePath = "github.com/cockroachdb/cockroach";
>  
>    src = fetchurl {
>      url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
> -    sha256 = "1vbz5j0y9ri8c99k8fc5rnwigay478p1mac5g402639ilkqd41fc";
> +    sha256 = "d819167dc109b566511cb6cef9aadc8c4f07b1be6a8b3108f4bbd14808d21faf";

Done. Thanks for correcting me! How did you obtain that hash?
