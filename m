From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia proprietary legacy driver 304 fails to compile
Date: Thu, 04 Jan 2018 04:22:43 +0000
Message-ID: <33395.c355195877@nixpkgs.nixlore.dev>
In-Reply-To: <33395@nixpkgs.nixlore.dev>
References: <33395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33395#issuecomment-355195877
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, I have never had an NVidia card, what is there to configure?

At least superficially, `pkgs_i686` looks bad due to closure size. Most NVidia owners are probably going to play 32-bit games, but there is OpenCL, artificial networks and bitcoin mining.
