From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: set `networking.firewall.allowedUDPPorts` automatically
Date: Tue, 23 Apr 2019 21:40:48 +0000
Message-ID: <60124.c485985431@nixpkgs.nixlore.dev>
In-Reply-To: <60124@nixpkgs.nixlore.dev>
References: <60124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60124#issuecomment-485985431
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We typically don't want to do this, with the notable exception of openssh. This is because it is easy for users to add this configuration setting, but difficult for users to remove it. I would personally prefer we not do this, even though I do understand that it makes common case configuration easier.
