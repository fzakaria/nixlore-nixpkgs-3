From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 22:12:08 +0000
Message-ID: <9948.c141840766@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141840766
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronlevin You're very welcome - glad I could help! And thank you for being so responsive. I just opened a PR to turn on those config settings by default, so you shouldn't need to customize your kernel for too much longer. I'll also update the wiki.

I'm not sure what it would entail, but I might also see if we can have our `nixos-generate-config` detect that the `brcmfmac` driver should be used, instead of `wl` - and also add the `enableAllFirmware` line.
