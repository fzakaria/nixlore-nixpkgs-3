From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Sun, 27 Oct 2019 10:58:45 +0000
Message-ID: <70995.rc339336578@nixpkgs.nixlore.dev>
In-Reply-To: <70995.rc336718969@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev> <70995.rc336718969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#discussion_r339336578
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/deeptools/default.nix b/pkgs/applications/science/biology/deeptools/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, pysam
> +, matplotlib
> +, plotly
> +, deeptoolsintervals
> +}:
> +
> +buildPythonPackage rec {
> +

Thank you for your help on this @jonringer. 

I've removed most of the blank lines I hope. Is there any guidelines for this? I seem to always want more blank lines than necessary.

I kept the package within the biology folder. Any special reason you want to move it to science? It is a bioinformatic tool alongside samtools, bedtools etc.
