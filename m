From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: optional NetworkManager dnsmasq integration
Date: Wed, 06 Dec 2017 07:42:11 +0000
Message-ID: <25337.c349560227@nixpkgs.nixlore.dev>
In-Reply-To: <25337@nixpkgs.nixlore.dev>
References: <25337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25337#issuecomment-349560227
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it a good idea to eventually move to integration of networkmanager with an existing dnsmasq service

Yes, probably.  One of the complicating factors is probably going to be networkmanager wanting to launch dnsmasq on its own, whereas nixos would normally launch it as a systemd unit.  Maybe networkmanager has gained some systemd integration in a recent release? That would be cool.
