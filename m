From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Thu, 04 Oct 2018 22:22:45 +0000
Message-ID: <45630.rc222845487@nixpkgs.nixlore.dev>
In-Reply-To: <45630.rc222817596@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev> <45630.rc222817596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#discussion_r222845487
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -0,0 +1,194 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "golang";
> +    repo = "go";
> +    rev = "go${version}";
> +    sha256 = "1k18d6rkijlgzn1zw4wphzcv6a6w9hb1msgrsh1102jb18644f2q";
> +  };
> +
> +  GOCACHE = "off";

this was solved here: https://github.com/NixOS/nixpkgs/pull/47260
