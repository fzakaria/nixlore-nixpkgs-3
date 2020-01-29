From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:34:44 +0000
Message-ID: <78772.rc372494176@nixpkgs.nixlore.dev>
In-Reply-To: <78772.r350238184@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.r350238184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372494176
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastdtw/default.nix b/pkgs/development/python-modules/fastdtw/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pythonImportsCheck = [ "fastdtw.fastdtw" ];
> +
> +  meta = {
> +    description = ''
> +      Python implementation of FastDTW.
> +      FastDTW is an approximate Dynamic Time Warping (DTW) algorithm that provides
> +      optimal or near-optimal alignments with an O(N) time and memory complexity.
> +    '';

description should be a one line summary. For longer descriptions use `longDescription`
