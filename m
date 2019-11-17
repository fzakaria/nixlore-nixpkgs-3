From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoipupdate: Init at 4.1.5
Date: Sun, 17 Nov 2019 19:01:21 +0000
Message-ID: <73578.rc347152936@nixpkgs.nixlore.dev>
In-Reply-To: <73578.patch.bc7f7cd1b52a@nixpkgs.nixlore.dev>
References: <73578@nixpkgs.nixlore.dev> <73578.patch.bc7f7cd1b52a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73578#discussion_r347152936
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/geoipupdate/default.nix b/pkgs/applications/misc/geoipupdate/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "maxmind";
> +    repo = "geoipupdate";
> +    rev = "v${version}";
> +    sha256 = "sha256:1k0bmsqgw35sdmaafinlr4qd5910fi598i8irxrz11394d3c8giv";
> +  };
> +
> +  modSha256 = "sha256:0jlg2p5qzfrw64ay5fphigf36yf67rjyw05vj5xhkqa630ph5ydr";

Drop the `sha256:` prefix
