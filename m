From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfcpu: init at 0.1.25
Date: Thu, 20 Jun 2019 15:46:04 +0000
Message-ID: <63552.rc295872538@nixpkgs.nixlore.dev>
In-Reply-To: <63552.rc295860206@nixpkgs.nixlore.dev>
References: <63552@nixpkgs.nixlore.dev> <63552.rc295860206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63552#discussion_r295872538
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pdfcpu/default.nix b/pkgs/applications/graphics/pdfcpu/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0vmmc7nnvpvsf92yi69rvqif1irkpya2shqyz49sa3s42jh1446b";
> +  };
> +
> +  modSha256 = "0cz4gs88s9z2yv1gc9ap92vv2j93ab6kr25zjgl2r7z6clbl5fzp";
> +
> +  subPackages = [ "cmd/pdfcpu" ];
> +
> +  outputs = [ "out" ];

Right, fixed in forced push.
