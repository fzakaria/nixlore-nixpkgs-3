From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inspectrum: 20160403 -> 20170218
Date: Thu, 16 Mar 2017 18:37:01 +0000
Message-ID: <23903.rc106498916@nixpkgs.nixlore.dev>
In-Reply-To: <23903.patch.ee69ee419bc9@nixpkgs.nixlore.dev>
References: <23903@nixpkgs.nixlore.dev> <23903.patch.ee69ee419bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23903#discussion_r106498916
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liquid-dsp/default.nix b/pkgs/development/libraries/liquid-dsp/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "liquid-dsp-${version}";
> +  version = "20170307";
> +
> +  src = fetchFromGitHub {
> +    owner = "jgaeddert";
> +    repo = "liquid-dsp";
> +    rev = "8c1978fa4f5662b8849fe712be716958f29cec0e";

v1.3.0 is too old?
