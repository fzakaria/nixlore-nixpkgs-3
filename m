From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: Enable color emoji as a fallback
Date: Fri, 07 Aug 2020 07:17:02 +0000
Message-ID: <86601.c670369496@nixpkgs.nixlore.dev>
In-Reply-To: <86601@nixpkgs.nixlore.dev>
References: <86601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86601#issuecomment-670369496
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benley That is fantastic. Works a treat for me. I monologued my [testing on #nixos-chat](https://logs.nix.samueldr.com/nixos-chat/2020-08-07#1596783478-1596784267;) -- the short of it being that placing the above snippet in `~/.config/fontconfig/fonts.conf` does not work (or rather, starts replacing numbers with their emoji counterparts), while the suggested `fonts.fontconfig.localConf` NixOS option works a treat. After the recent fontconfig 2.13 bump, I now have color emoji again, with no downsides (or at least, none that I've found in the past 10 minutes)!
