From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoipupdate: Init at 4.1.5
Date: Tue, 19 Nov 2019 15:41:59 +0000
Message-ID: <73578.rc348000996@nixpkgs.nixlore.dev>
In-Reply-To: <73578.rc347153443@nixpkgs.nixlore.dev>
References: <73578@nixpkgs.nixlore.dev> <73578.rc347153443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73578#discussion_r348000996
X-GitHub-Login: jonringer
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

It's just some way to link to the correct repo, as there may be other repos with the same name. github is commonly used as a landing page
