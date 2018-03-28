From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update JDK 9 and Eclipse to GTK 3
Date: Wed, 28 Mar 2018 00:45:18 +0000
Message-ID: <36703.c376722004@nixpkgs.nixlore.dev>
In-Reply-To: <36703@nixpkgs.nixlore.dev>
References: <36703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36703#issuecomment-376722004
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it is pointless now that 10 is out and 9 is EOL'd; if you want me to close this and just open a PR to remove 9 entirely instead, I'm okay with that.

I have a similar patch for openjdk10 (https://github.com/jerith666/nixpkgs/commit/599071d21271de79c5c094cbb93670102516a32c), which I'll make a PR for as soon as #37870 is merged.

I've been on vacation the last couple of days, but once I'm back at work I plan to roll eclipse forward to 10 as well, and will report in the PR for 599071d2 how well that goes.  I can also try to find some time to check the closure size too.
