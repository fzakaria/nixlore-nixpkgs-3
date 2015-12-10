From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: add service
Date: Thu, 10 Dec 2015 15:27:38 +0000
Message-ID: <11548.c163658470@nixpkgs.nixlore.dev>
In-Reply-To: <11548@nixpkgs.nixlore.dev>
References: <11548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11548#issuecomment-163658470
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They also call [a script to create the rules](https://github.com/miniupnp/miniupnp/blob/master/miniupnpd/netfilter/iptables_init.sh) before starting the service, I'm currently doing that via `firewall.extraCommands`. That could probably be integrated into the service, I'll also try running it as non-root.
