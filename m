From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: add RoutingPolicyRules-related options
Date: Mon, 02 Mar 2020 14:39:58 +0000
Message-ID: <81405.c593434321@nixpkgs.nixlore.dev>
In-Reply-To: <81405@nixpkgs.nixlore.dev>
References: <81405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81405#issuecomment-593434321
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated. I also removed some other 64bit integer occurrences in the process.

Naive question: Nix 2.2 was released more than a year ago. Any reason to keep supporting Nix < 2.2?

@GrahamcOfBorg test systemd-networkd
