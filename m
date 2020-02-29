From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: add RoutingPolicyRules-related options
Date: Sat, 29 Feb 2020 22:48:53 +0000
Message-ID: <81405.c593002536@nixpkgs.nixlore.dev>
In-Reply-To: <81405@nixpkgs.nixlore.dev>
References: <81405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81405#issuecomment-593002536
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch test fails because of #61602. I think it's safe to ignore it for now.

@GrahamcOfBorg test systemd-networkd
