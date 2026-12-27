From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prometheus-borgmatic-exporter: bump package and add myself as maintainer
Date: Sun, 27 Dec 2026 21:16:30 +0000
Message-ID: <608222.rc5068515913@nixpkgs.nixlore.dev>
In-Reply-To: <608222.patch.d19691564ca7@nixpkgs.nixlore.dev>
References: <608222@nixpkgs.nixlore.dev> <608222.patch.d19691564ca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608222#discussion_r5068515913
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227211630.5kA8YpRJzIF-kfOnDJKkqtGrA3zOu8nDU8x-VnTLLxI@z>

> diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
> @@ -7,15 +7,15 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "maxim-mityutko";
>      repo = "borgmatic-exporter";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-yeP/E3u0LUrqI5DmXbsai/kcrH6DS5A92J4tPNlvtUA=";
> +    hash = "sha256-AVPMfjSM2inZ105II1bOVgknPTAV7ZFRICGtZlaJDkQ=";

should be `sha256-Ahuyb+jVraE2iqspAB6NO5iD4MVRNhs1uOEX9CUrumA=`, the other one is for `0.6.4` :)
