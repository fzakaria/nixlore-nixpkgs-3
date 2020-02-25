From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_netpbm:_10.82.01_=E2=86=92_10.89.1?=
Date: Tue, 25 Feb 2020 23:47:00 +0000
Message-ID: <81063.rc384196194@nixpkgs.nixlore.dev>
In-Reply-To: <81063.patch.7566c09a0ccc@nixpkgs.nixlore.dev>
References: <81063@nixpkgs.nixlore.dev> <81063.patch.7566c09a0ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81063#discussion_r384196194
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
> @@ -1,39 +1,75 @@
> [...]
> -    sha256 = "17fmyjbxp1l18rma7gb0m8wd9kx2iwhqs8dd6fpalsn2cr8mf8hf";
> +    rev = "3735";
> +    sha256 = "hRepEUBlf83p77Amjze+Qz7XTHhCuPdV01K/UabR89Q=";
>    };
>  
> -  postPatch = /* CVE-2005-2471, from Arch */ ''
> +  postPatch = ''
> +    # CVE-2005-2471, from Arch

Is there an upstream bug?
