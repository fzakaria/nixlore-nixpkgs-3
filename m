From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] horizon: 20190716 -> 1.0.0
Date: Sat, 08 Feb 2020 14:44:52 +0000
Message-ID: <56497.rc376713937@nixpkgs.nixlore.dev>
In-Reply-To: <56497.patch.3107ec755bf2@nixpkgs.nixlore.dev>
References: <56497@nixpkgs.nixlore.dev> <56497.patch.3107ec755bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56497#discussion_r376713937
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +	pname = "horizon-eda";
> +	version = "1.0.0";
> +
> +	src = fetchFromGitHub {
> +		owner = "horizon-eda";
> +		repo = "horizon";
> +		rev = "3f777bd2501b953981d64cf2054c265ce8d65c02";

```suggestion
		rev = "v${version}";
```
