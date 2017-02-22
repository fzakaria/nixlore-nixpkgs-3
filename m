From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting new installation fails
Date: Wed, 22 Feb 2017 07:51:20 +0000
Message-ID: <23050.c281594681@nixpkgs.nixlore.dev>
In-Reply-To: <23050@nixpkgs.nixlore.dev>
References: <23050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23050#issuecomment-281594681
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I boot into generation 3, I actually can log in. I can then `nixos-rebuild switch` to get to generation 11 and log in there as normal user.

Also, my `configuration.nix` was copied from the old drive and should work as intended, I guess. So... I see no point in booting an arch or something. @fpletz not sure what the `nixos-install --chroot` command gives me in my situation?
