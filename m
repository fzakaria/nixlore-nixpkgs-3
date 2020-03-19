From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] page: init at 2.3.4
Date: Thu, 19 Mar 2020 18:24:27 +0000
Message-ID: <82949.rc395232760@nixpkgs.nixlore.dev>
In-Reply-To: <82949.rc395219042@nixpkgs.nixlore.dev>
References: <82949@nixpkgs.nixlore.dev> <82949.rc395219042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82949#discussion_r395232760
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/page/default.nix b/pkgs/tools/misc/page/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "page";
> +  version = "v2.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "I60R";
> +    repo = pname;
> +    rev = version;

done.
