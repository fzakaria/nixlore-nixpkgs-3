From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argbash: init at 2.8.1
Date: Thu, 10 Oct 2019 18:54:11 +0000
Message-ID: <70489.rc333682737@nixpkgs.nixlore.dev>
In-Reply-To: <70489.patch.f8a71878806b@nixpkgs.nixlore.dev>
References: <70489@nixpkgs.nixlore.dev> <70489.patch.f8a71878806b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70489#discussion_r333682737
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/argbash/default.nix b/pkgs/development/tools/misc/argbash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "matejak";
> +    repo = "argbash";
> +    rev = "${version}";
> +    sha256 = "0jzfr2w5pza33mvw6hq6rm1vjgrfy95dp4421403jnji3ziwgf0w";
> +  };
> +
> +  sourceRoot = "${src}/resources";

minor: i think a relative path is sufficient
