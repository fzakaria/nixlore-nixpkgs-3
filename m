From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: disable openFirewall by default
Date: Mon, 22 Mar 2021 16:04:45 +0000
Message-ID: <81490.c804188924@nixpkgs.nixlore.dev>
In-Reply-To: <81490@nixpkgs.nixlore.dev>
References: <81490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81490#issuecomment-804188924
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be doable with `nixos-option networking.firewall.allowedTCPPorts` or `nixops show-option (forgot which arguments come here though)`. Or do you want to have this in an automated way?

just like vulnix feeds back information about the state of the system, it should be fully automagic and avaible for all users without extra configuration.

[vulnix](https://github.com/flyingcircusio/vulnix)
