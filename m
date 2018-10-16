From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] global-platform-pro: 0.3.10-rc11 -> 18.09.14
Date: Tue, 16 Oct 2018 05:10:31 +0000
Message-ID: <48421.rc225399214@nixpkgs.nixlore.dev>
In-Reply-To: <48421.rc225327260@nixpkgs.nixlore.dev>
References: <48421@nixpkgs.nixlore.dev> <48421.rc225327260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48421#discussion_r225399214
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
> @@ -62,7 +32,7 @@ stdenv.mkDerivation rec {
>      '';
>      outputHashAlgo = "sha256";
>      outputHashMode = "recursive";
> -    outputHash = "15bbi7z9v601all9vr2azh8nk8rpz2vd91yvvw8id6birnbhn3if";
> +    outputHash = "1qwgvz6l5wia8q5824c9f3iwyapfskljhqf1z09fw6jjj1jy3b15";

Hmm… On a different computer on a different network I'm getting the same hash, and ofborg appears to have successfully built… are you on x86-64-linux / did you have some transient error that could have made [that loop](https://github.com/NixOS/nixpkgs/pull/48421/files/a55eb78a0d56c7971e8b5e0d6ee2496fbe33508a#diff-3f80555b27d7cb249ab01d104b052e6eL53) fail?
