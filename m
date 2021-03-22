From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: disable openFirewall by default
Date: Mon, 22 Mar 2021 19:33:13 +0000
Message-ID: <81490.c804338367@nixpkgs.nixlore.dev>
In-Reply-To: <81490@nixpkgs.nixlore.dev>
References: <81490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81490#issuecomment-804338367
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIU you won't if you didn't set `sshd.openFirewall`. If it's `null`, an eval error will be thrown and thus no bogus config will be deployed.

So does this mean that the default configuration as it is today, made by `nixos-generate-config` will fail to rebuild? 

Edit: Ah, I misremembered. You have to manually enable SSH anyway, so this just makes it a required option. I see.
