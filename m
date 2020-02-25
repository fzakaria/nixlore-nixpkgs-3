From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arrow-cpp: 0.15.1 -> 0.16.0
Date: Tue, 25 Feb 2020 09:48:11 +0000
Message-ID: <79817.rc383767267@nixpkgs.nixlore.dev>
In-Reply-To: <79817.rc379865490@nixpkgs.nixlore.dev>
References: <79817@nixpkgs.nixlore.dev> <79817.rc379865490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79817#discussion_r383767267
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -35,6 +35,7 @@ in stdenv.mkDerivation rec {
>    patches = [
>      # patch to fix python-test
>      ./darwin.patch
> +    ./use-upstream-target-names.patch

Upstreaming at https://github.com/apache/arrow/pull/6480.
