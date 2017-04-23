From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: login manager (slim, lightdm) does not start the window manager
Date: Sun, 23 Apr 2017 02:00:03 +0000
Message-ID: <25068.c296414035@nixpkgs.nixlore.dev>
In-Reply-To: <25068@nixpkgs.nixlore.dev>
References: <25068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25068#issuecomment-296414035
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next upgrade on the 17.03 channel should fix this (99dfb6dce37edcd1db7cb85c2db97089d9d5f442 just passed through Hydra).
nixos-unstable wasn't affected by this (seems like the channel is stuck).

> i also discovered, that the lightdm, slim, and gdm testcases are not channel-critical, and the gdm test has never passed on the 17.03 channel

That's a good point I've added an issue (#25131) in order not to forget this.
