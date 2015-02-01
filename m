From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update NixOS module files to include WindowMaker
Date: Sun, 01 Feb 2015 13:46:22 +0000
Message-ID: <6072.c72365271@nixpkgs.nixlore.dev>
In-Reply-To: <6072@nixpkgs.nixlore.dev>
References: <6072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6072#issuecomment-72365271
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wel, well...
I just run the procedure I learned in [1]. It is very useful to simple testing as I do in mpv and individual packages, but nothing so big as X11+windowmaker. I never tried to do something more advanced in testing Nixpkgs/NixOS from Github.

I even think to do something like a "Nixpkgs Heavy Testing" boot menu on Gummiboot (can I substitute it by Grub?) using my local copy of Nixpkgs, but I am very confused.

So, I can just rely on logic and intuition, and pray to not commit (pun not intended) any mistake.

P.S.: do you would prefer if I just remove the non-Windowmaker stuff for this commit? I think it is more useful if I just fix all things once here and now.

1- https://nixos.org/wiki/Create_and_debug_nix_packages.
