From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 0.13.0 -> 0.14.0
Date: Thu, 19 Oct 2017 16:12:37 +0000
Message-ID: <30493.c337958448@nixpkgs.nixlore.dev>
In-Reply-To: <30493@nixpkgs.nixlore.dev>
References: <30493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30493#issuecomment-337958448
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to figure out how this module is supposed to work...
If I enable it and remove everything I have that is XMonad and XServer related, I land on a plain tty1 prompt upon reboot.
I log in, I say `sway` and it complains about X not running.

Ideally, this module would just replace the xserver module and give me a UI to log in to etc. right?
Am I misunderstanding its purpose?

Also, would it not be better to sit in `services` next to `xserver` than in `programs`?
