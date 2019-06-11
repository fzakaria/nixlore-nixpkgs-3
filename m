From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel: 0.24.0 -> 0.26.0
Date: Tue, 11 Jun 2019 21:34:24 +0000
Message-ID: <62336.rc292669667@nixpkgs.nixlore.dev>
In-Reply-To: <62336.rc292653485@nixpkgs.nixlore.dev>
References: <62336@nixpkgs.nixlore.dev> <62336.rc292653485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62336#discussion_r292669667
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -63,34 +93,81 @@ let
> [...]
> +    };
>  
>    name = "bazel-${version}";
>  
>    src = fetchurl {
>      url = "https://github.com/bazelbuild/bazel/releases/download/${version}/${name}-dist.zip";
> -    sha256 = "11gsc00ghxqkbci8nrflkwq1lcvqawlgkaryj458b24si6bjl7b2";
> +    sha256 = "d26dadf62959255d58e523da3448a6222af768fe1224e321b120c1d5bbe4b4f2";

Nix's standard is base32, at least for now. See https://github.com/NixOS/nix/issues/806#issuecomment-475191490
