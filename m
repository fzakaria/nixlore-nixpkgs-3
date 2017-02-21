From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella: init 0.15.1
Date: Tue, 21 Feb 2017 05:07:49 +0000
Message-ID: <22824.rc102133058@nixpkgs.nixlore.dev>
In-Reply-To: <22824.patch.db986946ca6c@nixpkgs.nixlore.dev>
References: <22824@nixpkgs.nixlore.dev> <22824.patch.db986946ca6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22824#discussion_r102133058
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  name = "ja2-stracciatella-${version}";
> +  src = fetchFromGitHub {
> +    owner = "ja2-stracciatella";
> +    repo = "ja2-stracciatella";
> +    rev = "v${version}";
> +    sha256 = "0r7j6k7412b3qfb1rnh80s55zhnriw0v03zn5bp3spcqjxh4xhv1";
> +  };
> +  enableParallelBuild = true;

This should be `enableParallelBuilding`.
