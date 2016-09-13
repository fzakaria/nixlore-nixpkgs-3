From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service restarts after nixos-rebuild switch
Date: Tue, 13 Sep 2016 23:23:34 +0000
Message-ID: <18390.c246857614@nixpkgs.nixlore.dev>
In-Reply-To: <18390@nixpkgs.nixlore.dev>
References: <18390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18390#issuecomment-246857614
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a silent awesome wm crash. I've looked at `~/.awesome-errors`, X logs, journalctl and still have no clue why this happens.

I've also tried to reproduce the issue by sending a notification with `notify-send` with no luck.

Also tried reloading/restarting dbus -- that doesn't crash awesome either.
