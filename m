From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prometheus-borgmatic-exporter: bump package and add myself as maintainer
Date: Sun, 27 Dec 2026 21:29:37 +0000
Message-ID: <608222.rc5068568722@nixpkgs.nixlore.dev>
In-Reply-To: <608222.rc5068515913@nixpkgs.nixlore.dev>
References: <608222@nixpkgs.nixlore.dev> <608222.rc5068515913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608222#discussion_r5068568722
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227212937.bCH7AIUyzyDzKGoTaSeGA-J8c99xKoTk--TMaAx7FGk@z>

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

My bad, fixed
