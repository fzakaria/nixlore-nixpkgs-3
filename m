From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prometheus-borgmatic-exporter: bump package and add myself as maintainer
Date: Sun, 27 Dec 2026 21:32:39 +0000
Message-ID: <608222.rc5068581344@nixpkgs.nixlore.dev>
In-Reply-To: <608222.rc5068510588@nixpkgs.nixlore.dev>
References: <608222@nixpkgs.nixlore.dev> <608222.rc5068510588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608222#discussion_r5068581344
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227213239.2Xz0DbLKYfLtjmqeXIJuF9Tm9YCWDGwMV4-gjUdHkeA@z>

> diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
> @@ -7,15 +7,15 @@
>  }:
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
> -  pname = "prometheus-borgmatic-exporter";

mentioning https://github.com/NixOS/nixpkgs/issues/608011 for reference.

I wasn't aware of the flag and don't really know what the skip entails, but it seems a common solution and also skips the version check (which we may want anyway for 6.3+). So I guess lets go that route?
