From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs: 0.17.5 -> 1.0.4
Date: Fri, 14 Dec 2018 23:51:09 +0000
Message-ID: <52128.rc241922597@nixpkgs.nixlore.dev>
In-Reply-To: <52128.patch.04e2dd4c4fd1@nixpkgs.nixlore.dev>
References: <52128@nixpkgs.nixlore.dev> <52128.patch.04e2dd4c4fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52128#discussion_r241922597
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/mkdocs/default.nix b/pkgs/development/tools/documentation/mkdocs/default.nix
> @@ -4,25 +4,24 @@ with python.pkgs;
> [...]
>      rev = version;
> -    sha256 = "1l1dahpwqikmww3yx2m6j2134npk8vcikg9klsmpqjpza8nigwzw";
> +    sha256 = "1x35vgiskgz4wwrvi4m1mri5wlphf15p90fr3rxsy5bf19v3s9hs";
>    };
> 
> -  postPatch = ''
> -    substituteInPlace setup.py \
> -      --replace "tornado>=4.1,<5.0" "tornado>=4.1"

Unsure if this was a workaround or a precaution
