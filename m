From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack2: 1.9.13 -> 1.9.14
Date: Sat, 23 Nov 2019 03:24:55 +0000
Message-ID: <73952.c557761747@nixpkgs.nixlore.dev>
In-Reply-To: <73952@nixpkgs.nixlore.dev>
References: <73952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73952#issuecomment-557761747
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild count is 576 for x86_64. I believe it should be fine to go directly to master, it's not that much to build. Either that or staging-next if it can't go to master.

This fixes a big annoyance with aarch64, where a bunch of stuff transitively won't build. This should weigh in heavily in the branch to target.
