From: "wpcarro" <wpcarro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS: keyboard not working after boot
Date: Mon, 29 Jul 2019 15:46:35 +0000
Message-ID: <6132.c516047549@nixpkgs.nixlore.dev>
In-Reply-To: <6132@nixpkgs.nixlore.dev>
References: <6132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6132#issuecomment-516047549
X-GitHub-Login: wpcarro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure I'm having the same issues or not. My NixOS was working for a few versions after `nixos-install`, but recently the laptop keyboard and trackpad stopped working. I rolled back versions, but the problem persists.

Right now, my workaround is to plugin an external keyboard.

Does anyone have any recommended advice for troubleshooting this? I can't think of much at the moment other than installing `xev` to see if any of the laptop key events are firing.
