From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Fri, 28 Jul 2017 23:58:05 +0000
Message-ID: <25980.c318787098@nixpkgs.nixlore.dev>
In-Reply-To: <25980@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#issuecomment-318787098
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan You have my sympathies - I know how things can get to be that way (i.e. avoiding email etc), and it usually sucks.

**I'm 100% behind merging this and working forward on it.** I look forward to seeing the next iteration.

I would like to have the conversation about expanding bundlerEnv vs. splitting it based on use case etc. Something to find time with @zimbatm on, if we can.

Separately, I'd love to expand the question of testing - totally agree that the TAP stuff should either conquer or die, and the "oh, not that code" is exactly the guiding principle. If it dies, I would really like there to be a replacement though. (I do think that the testing layer itself is reasonably functional - there's some shell scripts to drive it, but they're just shims around nix-build). Who can we bring in on that?
