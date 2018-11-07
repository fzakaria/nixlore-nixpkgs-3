From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura-pdf-mupdf: 0.3.3 -> 0.3.4
Date: Wed, 07 Nov 2018 09:34:09 +0000
Message-ID: <49823.rc231434784@nixpkgs.nixlore.dev>
In-Reply-To: <49823.rc231318228@nixpkgs.nixlore.dev>
References: <49823@nixpkgs.nixlore.dev> <49823.rc231318228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49823#discussion_r231434784
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/pdf-mupdf/default.nix b/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
> @@ -1,13 +1,20 @@
> [...]
> +  # src = fetchurl {
> +  #   url = "https://pwmt.org/projects/zathura-pdf-mupdf/download/${name}.tar.xz";
> +  #   sha256 = "1zbaqimav4wfgimpy3nfzl10qj7vyv23rdy2z5z7z93jwbp2rc2j";
> +  # };
> +  src = fetchFromGitHub {
> +    owner = "pwmt";
> +    repo = "zathura-pdf-mupdf";
> +    rev = "0.3.4";

Good catch!
