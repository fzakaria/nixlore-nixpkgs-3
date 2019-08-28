From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotestsum: Init at 0.3.5
Date: Wed, 28 Aug 2019 17:22:28 +0000
Message-ID: <67618.rc318700652@nixpkgs.nixlore.dev>
In-Reply-To: <67618.patch.1c9253ce2b51@nixpkgs.nixlore.dev>
References: <67618@nixpkgs.nixlore.dev> <67618.patch.1c9253ce2b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67618#discussion_r318700652
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotestsum/default.nix b/pkgs/development/tools/gotestsum/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "gotestyourself";
> +    repo = "gotestsum";
> +    rev = "v${version}";
> +    sha256 = "1d4sbvk9wqzl3g3da8inqdkvd43rkwvmq969jlgl1k1agv5xjxqv";
> +  };
> +
> +  modSha256 = "1q1rx3m25zw1xx3srfpaqmazgw987hdkpd9lhxcg2fg5qfz97psd";

i got a different sha
```suggestion
  modSha256 = "1dgs643pmcw68yc003zss52hbvsy6hxzwkrhr0qmsqkmzxryb3bn";
```
