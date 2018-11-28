From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam-hardware: fix uinput udev rule
Date: Wed, 28 Nov 2018 14:07:27 +0000
Message-ID: <50901.c442458632@nixpkgs.nixlore.dev>
In-Reply-To: <50901@nixpkgs.nixlore.dev>
References: <50901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50901#issuecomment-442458632
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I tried with kernel 4.19 and I can reproduce your behavior, at boot the ACL isn't applied.

Edit: sorry for the noise, I just forgot to enable my module
