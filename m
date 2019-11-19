From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoipupdate: Init at 4.1.5
Date: Tue, 19 Nov 2019 14:35:02 +0000
Message-ID: <73578.rc347958257@nixpkgs.nixlore.dev>
In-Reply-To: <73578.rc347153443@nixpkgs.nixlore.dev>
References: <73578@nixpkgs.nixlore.dev> <73578.rc347153443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73578#discussion_r347958257
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/geoipupdate/default.nix b/pkgs/applications/misc/geoipupdate/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "1k0bmsqgw35sdmaafinlr4qd5910fi598i8irxrz11394d3c8giv";
> +  };
> +
> +  modSha256 = "0jlg2p5qzfrw64ay5fphigf36yf67rjyw05vj5xhkqa630ph5ydr";
> +
> +  meta = with stdenv.lib; {
> +    description = "Automatic GeoIP database updater";
> +    license = with licenses; [ asl20 ];

I thought about that but I wasn't sure if this is really the homepage :/
