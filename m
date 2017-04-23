From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Add Darwin as platform to various "broken" packages that actually build
Date: Sun, 23 Apr 2017 22:20:48 +0000
Message-ID: <25066.c296493060@nixpkgs.nixlore.dev>
In-Reply-To: <25066@nixpkgs.nixlore.dev>
References: <25066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25066#issuecomment-296493060
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so a rundown on those 3:

- fbida doesn't seem to ever have worked. I'm not sure why I had it in there. I just reverted it.
- pkgs.corn should be pkgs.cron, I messed up the name in the commit message, I can rework it if you want but I've been trying not to rebase unless absolutely necessary
- pkgs.vte should be pkgs.gnome3.vte

I can also squash the 2 reverted commits if you want but again I'm trying to avoid modifying commit hashes just in case you were working off of them.
