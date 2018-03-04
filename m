From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-otp: 1.0.0 -> 1.1.0
Date: Sun, 04 Mar 2018 20:24:09 +0000
Message-ID: <36308.rc172063055@nixpkgs.nixlore.dev>
In-Reply-To: <36308.patch.20476cdf9322@nixpkgs.nixlore.dev>
References: <36308@nixpkgs.nixlore.dev> <36308.patch.20476cdf9322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36308#discussion_r172063055
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass-otp/default.nix b/pkgs/tools/security/pass-otp/default.nix
> @@ -5,8 +5,8 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "tadfisher";
>      repo = "pass-otp";
> -    rev = "f2feb3082324a91089782af9b7fbb71d34aa213d";
> -    sha256 = "0iklvcfgw1320dggdr02lq3bc7xvnd2934l1w9kkjpbsfmhs955c";
> +    rev = "9edb479405156f5712dd101661b86bd599904e8d";

Please release tags here: `v1.1.0`: https://github.com/tadfisher/pass-otp/releases
