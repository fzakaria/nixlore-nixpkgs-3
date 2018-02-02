From: "savorocks" <savorocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to install
Date: Fri, 02 Feb 2018 12:25:58 +0000
Message-ID: <34508.c362572997@nixpkgs.nixlore.dev>
In-Reply-To: <34508@nixpkgs.nixlore.dev>
References: <34508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34508#issuecomment-362572997
X-GitHub-Login: savorocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow managed to install default nixos generated config (without the kde desktop environment) from the 17.09 live cd (i previously tried with the older live cd 16.09). When I tried to install with the older live cd, I of course added a new nixos channel (either unstable or 17.03, from the current nixos manual) and then run nix-channel --update, but it failed every time. 

When I did that, I managed to boot into the installed system and ran nixos-rebuild switch without problems. So I guess this is kind of an ad-hoc solution...
