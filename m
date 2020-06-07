From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.org-roam: init at 0.1.2
Date: Sun, 07 Jun 2020 21:13:48 +0000
Message-ID: <80280.c640280867@nixpkgs.nixlore.dev>
In-Reply-To: <80280@nixpkgs.nixlore.dev>
References: <80280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80280#issuecomment-640280867
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @JeffreyBenjaminBrown!

It's in `melpaPackages`, not `melpaStablePackages`. Move org-roam just a couple of lines below under `with melpaPackages`—that should help.

FWIW, here is the relevant part of my config: [README.org:671](https://github.com/rasendubi/dotfiles/blame/2a68cd98bb2bb7d7dd029c0c11d83c79d6916e6c/README.org#L671)
