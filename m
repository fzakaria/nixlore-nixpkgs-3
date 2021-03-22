From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: disable openFirewall by default
Date: Mon, 22 Mar 2021 17:57:10 +0000
Message-ID: <81490.c804272602@nixpkgs.nixlore.dev>
In-Reply-To: <81490@nixpkgs.nixlore.dev>
References: <81490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81490#issuecomment-804272602
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU you won't if you didn't set `sshd.openFirewall`. If it's `null`, an eval error will be thrown and thus no bogus config will be deployed.
