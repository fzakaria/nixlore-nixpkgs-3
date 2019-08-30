From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: init at 3.5
Date: Fri, 30 Aug 2019 14:20:06 +0000
Message-ID: <67759.rc319534297@nixpkgs.nixlore.dev>
In-Reply-To: <67759.rc319486174@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev> <67759.rc319486174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759#discussion_r319534297
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +     owner = "colmap";
> +     repo = "colmap";
> +     rev = version;
> +     sha256 = "1vnb62p0y2bnga173wmjs0lnyqdjikv0fkcxjzxm8187khk2lly8";
> +  };
> +  
> +  buildInputs = [ boost_static ceres-solver eigen freeimage

I would personally put a newline after `[` and before `]` but I get this is personal preference
