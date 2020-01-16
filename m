From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unoconv: 0.6 -> 0.8.2
Date: Thu, 16 Jan 2020 17:17:21 +0000
Message-ID: <77832.rc367547075@nixpkgs.nixlore.dev>
In-Reply-To: <77832.patch.f7a17cb958d8@nixpkgs.nixlore.dev>
References: <77832@nixpkgs.nixlore.dev> <77832.patch.f7a17cb958d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77832#discussion_r367547075
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/unoconv/default.nix b/pkgs/tools/text/unoconv/default.nix
> @@ -7,19 +7,18 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "unoconv-0.6";
> -
> -  src = fetchurl {
> -    url = "http://dag.wieers.com/home-made/unoconv/${name}.tar.gz";
> -    sha256 = "1m3kv942zf5rzyrbkil0nhmyq9mm3007y64bb3s7w88mhr5n23kr";
> +  name = "unoconv";

Use "pname" instead of "name" here.
