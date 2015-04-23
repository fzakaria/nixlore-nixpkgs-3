From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch Qt 5.4.1 to use XDG_CONFIG_DIRS in QSettings
Date: Thu, 23 Apr 2015 22:04:18 +0000
Message-ID: <7525.c95731822@nixpkgs.nixlore.dev>
In-Reply-To: <7525@nixpkgs.nixlore.dev>
References: <7525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7525#issuecomment-95731822
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While there are relatively few packages depending on Qt 5, it is a large rebuild itself. Hydra is so overloaded, we need to be much more careful about merging directly to master.

> My concern is that I really don't like recompiling my whole system due to binaries not being available via nix-channel yet. Is developing off of staging a pain? Can I just maybe wait for some time for this to move to master and eventually nix-channels?

Yes, that's what I would recommend. The staging branch is regularly broken. I would not recommend running on anything newer than master.
