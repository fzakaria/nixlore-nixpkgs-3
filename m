From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch causes my gnome wayland session to restart
Date: Wed, 23 Oct 2019 16:34:16 +0000
Message-ID: <71818.c545529543@nixpkgs.nixlore.dev>
In-Reply-To: <71818@nixpkgs.nixlore.dev>
References: <71818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71818#issuecomment-545529543
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've experienced the same thing. It isn't every single `nixos-rebuild switch`, but it happened two nights in a row at 4:48 AM (the time that the `autoUpgrade` happens), and I am concerned it will happen again. I'd guess it's something to do with the NixOS release number -- switching from `/nix/store/ahac32l0lsyy28h2qf66irg208cqnrs5-nixos-system-golden-cloud-19.09.907.f6dac808387` to `/nix/store/ss6ly6cqg6482pj6m08dglq2k63906iy-nixos-system-golden-cloud-19.09.891.80b42e630b2`, or back, kills the GNOME session. Maybe some GNOME updates recently rolled out and I just got unlucky that it happened two nights in a row?
