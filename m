From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts not installing
Date: Sat, 13 Oct 2018 19:09:33 +0000
Message-ID: <47921.c429567472@nixpkgs.nixlore.dev>
In-Reply-To: <47921@nixpkgs.nixlore.dev>
References: <47921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47921#issuecomment-429567472
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry for not making myself clear but the font fails to install, as in when I have that line in my configuration the deployment of said configuration gets stuck at the point of trying to build the nerdfonts package and I have to kill the process and remove the line in order for the configuration to deploy properly. I believe the package is somehow broken as I have tested now on multiple systems with the same result. If you try and install the package with nix-env the same result will occur and you will have to kill the process as it hangs infinitely.
