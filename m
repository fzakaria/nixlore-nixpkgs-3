From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't disable NixOS service modem-manager
Date: Mon, 04 Jun 2018 14:41:26 +0000
Message-ID: <41055.c394379119@nixpkgs.nixlore.dev>
In-Reply-To: <41055@nixpkgs.nixlore.dev>
References: <41055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41055#issuecomment-394379119
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any modem-manager service being declared in nixpkgs/nixos.

Can you give me the output of `systemctl cat ModemManager` or `systemctl cat modem-manager`? I suspect that this is a user service that is being spawned by network-manager itself as I don't see it on my system.
