From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: optional NetworkManager dnsmasq integration
Date: Wed, 01 Nov 2017 10:38:23 +0000
Message-ID: <25337.c341070024@nixpkgs.nixlore.dev>
In-Reply-To: <25337@nixpkgs.nixlore.dev>
References: <25337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25337#issuecomment-341070024
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `useNetworkd` is fine with `services.dnsmasq` but not `networking.networkmanager.useDnsmasq`?

However I've been noticing that my DNS server restarts every hour or so, and causes problems.
