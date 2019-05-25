From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytcc: init at 1.8.1
Date: Sat, 25 May 2019 01:55:01 +0000
Message-ID: <61998.rc287547081@nixpkgs.nixlore.dev>
In-Reply-To: <61998.patch.8ca86c757db9@nixpkgs.nixlore.dev>
References: <61998@nixpkgs.nixlore.dev> <61998.patch.8ca86c757db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61998#discussion_r287547081
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ytcc/default.nix b/pkgs/tools/networking/ytcc/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "woefe";
> +    repo = "ytcc";
> +    rev = "v${version}";
> +    sha256 = "080p145j5pg8db88kb0y3x1pfc3v4aj3w68pdihlmi68dhjdr7i7";
> +  };
> +
> +  doCheck = false;

Always nice if you can include a comment why.
