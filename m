From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq should have dependency on networking.extraHosts for restarting purposes
Date: Sat, 18 Jul 2015 11:14:43 +0000
Message-ID: <8874.c122530806@nixpkgs.nixlore.dev>
In-Reply-To: <8874@nixpkgs.nixlore.dev>
References: <8874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8874#issuecomment-122530806
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `systemd.services.dnsmasq.restartTriggers` is what you're looking for.
