From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sat, 16 Feb 2019 21:00:57 +0000
Message-ID: <55422.rc257476986@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.81e02cf02d18@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.81e02cf02d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r257476986
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ethash/default.nix b/pkgs/development/libraries/ethash/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      owner = "chfast";
> +      repo = "ethash";
> +      rev = "v${version}";
> +      sha256 = "0qiixvxbpl2gz7jh1qs8lmyk7wzv6ffnl7kckqgrpgm547nnn8zy";
> +    };
> +
> +  buildInputs = [
> +    cmake

cmake should be a nativeBuildInputs
