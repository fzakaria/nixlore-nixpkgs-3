From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Wed, 18 Oct 2017 12:12:25 +0000
Message-ID: <30473.rc145394657@nixpkgs.nixlore.dev>
In-Reply-To: <30473.patch.604aa24f853d@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev> <30473.patch.604aa24f853d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#discussion_r145394657
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygccxml/default.nix b/pkgs/development/python-modules/pygccxml/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo   = "pygccxml";
> +    rev    = "v${version}";
> +    sha256 = "02ip03s0vmp7czzflbvf7qnybibfrd0rzqbc5zfmq3zmpnck3hvm";
> +  };
> +
> +  propagatedBuildInputs = [ pkgs.castxml ];
> +
> +  doCheck = false;

can you include a comment with a reason
