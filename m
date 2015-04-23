From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch Qt 5.4.1 to use XDG_CONFIG_DIRS in QSettings
Date: Thu, 23 Apr 2015 17:02:44 +0000
Message-ID: <7525.c95654921@nixpkgs.nixlore.dev>
In-Reply-To: <7525@nixpkgs.nixlore.dev>
References: <7525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7525#issuecomment-95654921
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is your own patch, right?

@vcunat Are you asking whether I wrote it?  If so, yes.

With this patch going into staging, how shall I best handle my lxqt 0.9 patch?  My concern is that I really don't like recompiling my whole system due to binaries not being available via nix-channel yet.  Is developing off of staging a pain?  Can I just maybe wait for some time for this to move to master and eventually nix-channels?
