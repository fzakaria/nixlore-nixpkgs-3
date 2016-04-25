From: "swistak35" <swistak35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pws: Init at 1.0.6
Date: Mon, 25 Apr 2016 01:01:04 +0000
Message-ID: <14963.c214078299@nixpkgs.nixlore.dev>
In-Reply-To: <14963@nixpkgs.nixlore.dev>
References: <14963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14963#issuecomment-214078299
X-GitHub-Login: swistak35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you've meant with the first task on the TODO list (my first contribution here) - I've executed `nix-build --option build-use-chroot true -A pws -I nixpkgs=/vagrant` on my nixbox and it generated package successfuly, `result/bin/pws` works fine.

I have NixOS on vagrant using https://github.com/zimbatm/nixbox
I've also tested whole flow manually on this nixbox (so, I've added `pws` package through `/etc/nixos/configuration.nix`, and then I've tested whether it work in Xfce).

Not yet sure what's going on with this `nix-shell` check from the checklist, if it's needed, I'll try to dive in this soon.
