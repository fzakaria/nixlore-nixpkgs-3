From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/buildFHSEnv: /etc/localtime symlink to /.host-etc/localtime hides the zone name, so Java falls back to GMT
Date: Fri, 01 Jan 2027 13:41:43 +0000
Message-ID: <610050.c8282290771@nixpkgs.nixlore.dev>
In-Reply-To: <610050@nixpkgs.nixlore.dev>
References: <610050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610050#issuecomment-8282290771
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already do a mildly sus hack for this in Steam: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/st/steam/package.nix#L115-L118

It may be worth making it part of buildfhsenv in general.
