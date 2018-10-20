From: "XA21X" <XA21X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Modularize the firewall and nixify the rules
Date: Sat, 20 Oct 2018 16:55:46 +0000
Message-ID: <23181.c431598795@nixpkgs.nixlore.dev>
In-Reply-To: <23181@nixpkgs.nixlore.dev>
References: <23181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23181#issuecomment-431598795
X-GitHub-Login: XA21X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 FYI, just implemented ipvlans using both networkd and the plain scripted approach in https://github.com/NixOS/nixpkgs/pull/48753 and I've tested them successfully with the per-interface allowedTCPPorts.
