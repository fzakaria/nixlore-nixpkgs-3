From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromecast doesn't work with NixOS firewall enabled
Date: Sun, 23 Jun 2019 18:49:38 +0000
Message-ID: <49630.c504777097@nixpkgs.nixlore.dev>
In-Reply-To: <49630@nixpkgs.nixlore.dev>
References: <49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49630#issuecomment-504777097
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rprije looking through the gnomecase issue tracker, I was pointed to https://blog.g3rt.nl/allow-google-chromecast-host-firewall-iptables.html, which also only shows a (slightly altered) port range.

Can you check by setting `networking.firewall.logRefusedConnections` / `networking.firewall.logRefusedPackets` to `true` what else is missing?
