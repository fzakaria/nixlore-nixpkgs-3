From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: Specify SyslogIdentifier= for systemd services
Date: Sun, 10 May 2020 18:24:16 +0000
Message-ID: <86797.c626368604@nixpkgs.nixlore.dev>
In-Reply-To: <86797@nixpkgs.nixlore.dev>
References: <86797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86797#issuecomment-626368604
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/acme 

It might be better to systematically set these in the systemd machinery rather than playing whack-a-mole with every service (#86911, #86915)?
