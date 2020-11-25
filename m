From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] squeak: 4.10.2.2614 -> 202003021730
Date: Wed, 25 Nov 2020 21:33:22 +0000
Message-ID: <86741.rc530653123@nixpkgs.nixlore.dev>
In-Reply-To: <86741.patch.53b3cd86caaa@nixpkgs.nixlore.dev>
References: <86741@nixpkgs.nixlore.dev> <86741.patch.53b3cd86caaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86741#discussion_r530653123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
> @@ -1,33 +1,55 @@
> [...]
> -  src = fetchurl {
> -    sha256 = "0bpwbnpy2sb4gylchfx50sha70z36bwgdxraym4vrr93l8pd3dix";
> -    url = "http://squeakvm.org/unix/release/Squeak-${version}-src.tar.gz";
> +  src = fetchFromGitHub {
> +    owner="OpenSmalltalk";
> +    repo="opensmalltalk-vm";
> +    rev="${version}";
> +    sha256 = "0qxnmw5q836m09y7pkii1dwkjsjwa86pyhwxj11hxsf815r15c0v";

```suggestion
    sha256 = "1cs0vmza1nq03i5f6w3j6l78j76qwlmc2aakvc10ivmy4vknglmc";
```
