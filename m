From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotestsum: Init at 0.3.5
Date: Sat, 31 Aug 2019 03:38:08 +0000
Message-ID: <67618.rc319709939@nixpkgs.nixlore.dev>
In-Reply-To: <67618.rc319703975@nixpkgs.nixlore.dev>
References: <67618@nixpkgs.nixlore.dev> <67618.rc319703975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67618#discussion_r319709939
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotestsum/default.nix b/pkgs/development/tools/gotestsum/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "1d4sbvk9wqzl3g3da8inqdkvd43rkwvmq969jlgl1k1agv5xjxqv";
> +  };
> +
> +  modSha256 = "1dgs643pmcw68yc003zss52hbvsy6hxzwkrhr0qmsqkmzxryb3bn";
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/gotestyourself/gotestsum;
> +    description = "A human friendly `go test` runner";

I think you mean the homepage, right?
