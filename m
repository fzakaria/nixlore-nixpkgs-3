From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel: 0.24.0 -> 0.26.0
Date: Tue, 11 Jun 2019 20:55:27 +0000
Message-ID: <62336.rc292656074@nixpkgs.nixlore.dev>
In-Reply-To: <62336.rc292653485@nixpkgs.nixlore.dev>
References: <62336@nixpkgs.nixlore.dev> <62336.rc292653485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62336#discussion_r292656074
X-GitHub-Login: Profpatsch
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

Hashes can have multiple encodings, This looks like the first one is base32 while the second is base16
