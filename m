From: "stefanwouldgo" <stefanwouldgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.12.0 -> 0.13.0
Date: Thu, 29 Sep 2016 12:07:33 +0000
Message-ID: <19074.c250448054@nixpkgs.nixlore.dev>
In-Reply-To: <19074@nixpkgs.nixlore.dev>
References: <19074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19074#issuecomment-250448054
X-GitHub-Login: stefanwouldgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thank you. Done. Do I need to open a new pull request now?

Robert Helgesson notifications@github.com schrieb am Do., 29. Sep. 2016
um 13:56 Uhr:

> I would fix this the lazy way by making a copy of the bitcoin.nix file
> and then hard reset the branch to match the master branch. Then move the
> changed file back to pkgs/applications/altcoins/bitcoin.nix and make a
> new commit with that file. Then do a force push.
> 
> The necessary commands are probably something like
> 
> $ cp pkgs/applications/altcoins/bitcoin.nix tmp-bitcoin.nix
> $ git reset --hard upstream/master
> $ cp tmp-bitcoin.nix pkgs/applications/altcoins/bitcoin.nix
> $ git commit -am 'bitcoin: 0.12.0 -> 0.13.0'
> $ git push --force
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19074#issuecomment-250445911, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/AAsGkFVfyEr7e6XVb_SDkAQ9bkkmJYn6ks5qu6d7gaJpZM4KJy5h
> .
