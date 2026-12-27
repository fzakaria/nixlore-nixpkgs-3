From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prometheus-borgmatic-exporter: bump package and add myself as maintainer
Date: Sun, 27 Dec 2026 21:18:15 +0000
Message-ID: <608222.rc5068522992@nixpkgs.nixlore.dev>
In-Reply-To: <608222.rc5068510588@nixpkgs.nixlore.dev>
References: <608222@nixpkgs.nixlore.dev> <608222.rc5068510588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608222#discussion_r5068522992
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227211815.cccgRvPXToeGdiBgeWjkE17nnR3ykwb4obAE38BkfPE@z>

> diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
> @@ -7,15 +7,15 @@
>  }:
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
> -  pname = "prometheus-borgmatic-exporter";

What about `dontCheckPythonMetadata = true;`?
