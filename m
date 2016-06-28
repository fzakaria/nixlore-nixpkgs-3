From: "thedebugger" <thedebugger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALSA permission errors after update
Date: Tue, 28 Jun 2016 19:37:30 +0000
Message-ID: <5408.c229158425@nixpkgs.nixlore.dev>
In-Reply-To: <5408@nixpkgs.nixlore.dev>
References: <5408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5408#issuecomment-229158425
X-GitHub-Login: thedebugger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I restart the machine after the switch and run into the same problem. But I didn't see the permission denied message in the logs. These are my systemd logs when i ran into the problem -- https://gist.github.com/thedebugger/60a5e5b51339cc2c26d583fcf51de2da

Btw, restart did fix the problem.
