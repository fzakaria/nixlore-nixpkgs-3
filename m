From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Fri, 25 Jan 2019 01:08:21 +0000
Message-ID: <54530.rc250836080@nixpkgs.nixlore.dev>
In-Reply-To: <54530.rc250522902@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev> <54530.rc250522902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#discussion_r250836080
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/dvc/default.nix b/pkgs/applications/version-management/dvc/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "iterative";
> +    repo = "dvc";
> +    rev = version;
> +    sha256 = "163lnn8z4ig5dgl2jdkrlqwziyn28shswysq7gpamp8ri0g2ccx3";
> +  };
> +
> +  buildInputs = [ git ];

Done.
