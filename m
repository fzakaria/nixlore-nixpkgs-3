From: "nrolland" <nrolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found requirements aren't documented
Date: Wed, 02 Mar 2016 12:00:57 +0000
Message-ID: <12044.c191211512@nixpkgs.nixlore.dev>
In-Reply-To: <12044@nixpkgs.nixlore.dev>
References: <12044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12044#issuecomment-191211512
X-GitHub-Login: nrolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no `/nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite`, adding a channel as root and  `sudo nix-channel --update` does not generate one.

when I add a channel 15.09, I have the database in `/nix/var/nix/profiles/per-user/root/channels/nixos-15.09/programs.sqlite`  (while command-not-found is looking for `.... /nixos/..`.)

is there a specific command to get around that ?
