From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scripted-networking: use udev to configure link MACAddress and MTUBytes
Date: Mon, 18 May 2020 07:45:14 +0000
Message-ID: <88032.c630005732@nixpkgs.nixlore.dev>
In-Reply-To: <88032@nixpkgs.nixlore.dev>
References: <88032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88032#issuecomment-630005732
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very nice. I have some local changes that also writes out .network and .link files for wireguard (this is obviously only for systemd-networkd) instead of using our custom code. I should have some time this coming weekend to get a PR going for that.
