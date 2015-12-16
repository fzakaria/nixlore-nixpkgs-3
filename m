From: "prikhi" <prikhi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: profile-sync-daemon: New version available and useOverlayFS?
Date: Wed, 16 Dec 2015 14:03:24 +0000
Message-ID: <6576.c165114331@nixpkgs.nixlore.dev>
In-Reply-To: <6576@nixpkgs.nixlore.dev>
References: <6576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6576#issuecomment-165114331
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woo, you bumped this while I had free time so I actually worked on it - thanks :P

psd had an overhaul where the configuration and services were moved to the user instead of the system(`~/.config/psd/psd.conf` and `systemctl --user`). Should NixOS still handle the configuration and services?

I've got the latest package built, but haven't messed with nixos modules in a while so not sure what the best way to handle user services and config files is.
