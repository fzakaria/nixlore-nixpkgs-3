From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update to docker 1.13.x
Date: Tue, 06 Dec 2016 16:02:57 +0000
Message-ID: <20656.rc91108934@nixpkgs.nixlore.dev>
In-Reply-To: <20656.patch.74d4d3e4f9be@nixpkgs.nixlore.dev>
References: <20656@nixpkgs.nixlore.dev> <20656.patch.74d4d3e4f9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20656#discussion_r91108934
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -11,15 +11,50 @@ with lib;
> [...]
> +    src = fetchFromGitHub {
> +      owner = "krallin";
> +      repo = "tini";
> +      rev = "949e6facb77383876aeff8a6944dde66b3089574";
> +      sha256 = "0zj4kdis1vvc6dwn4gplqna0bs7v6d1y2zc8v80s3zi018inhznw";
> +    };
> +
> +    patchPhase = ''

Why is this needed?
