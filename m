From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd-jgrpp: 0.73.5 -> 0.74.0
Date: Fri, 18 Dec 2026 02:18:30 +0000
Message-ID: <602316.c7827923633@nixpkgs.nixlore.dev>
In-Reply-To: <602316@nixpkgs.nixlore.dev>
References: <602316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602316#issuecomment-7827923633
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've decided to go a little more in detail since @ArtifyCZ seems curious how the update bot works:
The bot [queues packages](https://nixpkgs-update-logs.nixos.org/~supervisor/queue.html) and go through them roughly every 10~12 days. Right now it is taking 10.5 days.

You can check the bot logs for this package here: https://nixpkgs-update-logs.nixos.org/openttd-jgrpp/

The gaming team uses this tool: https://nixkeeper.com/?pkg=openttd-jgrpp There you can check the next estimated date is Dec 21, 2026 (in 3 days) in the update failures panel, so if upstream cuts a new release before that and nothing needs manual changes, it will open a PR around that date.

If you have any questions feel free to ping me or reach me on matrix. :)
