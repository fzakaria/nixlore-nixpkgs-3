From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sat, 29 Feb 2020 03:24:39 +0000
Message-ID: <80075.c592841862@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-592841862
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `mesa.dev` should provide this, but on derivation the `mesa/include/GL` folder does not contain this header, but if I [download manually from the source](https://github.com/NixOS/nixpkgs/blob/ca3531850844e185d483fb878fcd00c6b44069e5/pkgs/development/libraries/mesa/default.nix#L40), it contains the header, it's like `mesa` derivation is removing the header :thinking:
