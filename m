From: "maninalift" <maninalift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Tue, 14 Mar 2017 15:21:22 +0000
Message-ID: <19703.c286455271@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-286455271
X-GitHub-Login: maninalift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I would point your attention to a config for nextcloud on nginx that is out there https://github.com/eqyiel/deployments/blob/master/realms/tsumugi.rkm.id.au/nextcloud.nix


*Pointing out a few differences:* This config includes acme ssl and uses the existing nixos package (what it does with running the php from the package directory and using another directory for state has caused me some problems but doesn't seem like a bad idea) rather than defining one locally. It sets up a cron job. 

I'm a nixos noob just trying to get something working at the moment.
