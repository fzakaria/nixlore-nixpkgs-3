From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Tue, 17 Mar 2020 07:27:40 +0000
Message-ID: <82634.rc393485683@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc393438554@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc393438554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r393485683
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/update.sh b/pkgs/applications/science/electronics/kicad/update.sh
> @@ -175,6 +175,13 @@ done
>  printf "}\n"
>  } > "${tmp}"
>  
> +grep "\"\"" "${tmp}"

i've added `set -e`, waiting for a rebuild on latest revs and got to go afk for a while, maybe don't merge this until then
