From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use Interactive bash for GCE
Date: Wed, 05 Dec 2018 01:47:57 +0000
Message-ID: <51495.rc238906124@nixpkgs.nixlore.dev>
In-Reply-To: <51495.rc238611741@nixpkgs.nixlore.dev>
References: <51495@nixpkgs.nixlore.dev> <51495.rc238611741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51495#discussion_r238906124
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
> @@ -25,7 +25,7 @@ buildPythonApplication rec {
>      for file in $(find google_compute_engine -type f); do
>        substituteInPlace "$file" \
>          --replace /bin/systemctl "${systemd}/bin/systemctl" \
> -        --replace /bin/bash "${bash}/bin/bash" \
> +        --replace /bin/bash "${bashInteractive}/bin/bash" \

Sorry, I forget to push my local changes...
