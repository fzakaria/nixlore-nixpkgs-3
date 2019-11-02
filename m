From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-geiger: init at 0.7.3
Date: Sat, 02 Nov 2019 23:42:53 +0000
Message-ID: <72633.rc341829855@nixpkgs.nixlore.dev>
In-Reply-To: <72633.patch.f4530411ca35@nixpkgs.nixlore.dev>
References: <72633@nixpkgs.nixlore.dev> <72633.patch.f4530411ca35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72633#discussion_r341829855
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-geiger/default.nix b/pkgs/development/tools/rust/cargo-geiger/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "anderejd";
> +    repo = pname;
> +    rev = "${pname}-${version}";
> +    sha256 = "1lm8dx19svdpg99zbpfcm1272n18y63sq756hf6k99zi51av17xc";
> +  };
> +
> +  doCheck = false;

why exclude tests?
