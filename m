From: "tsaeger" <tsaeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.0 -> 6.0-20170729
Date: Thu, 07 Sep 2017 03:31:18 +0000
Message-ID: <28334.c327674000@nixpkgs.nixlore.dev>
In-Reply-To: <28334@nixpkgs.nixlore.dev>
References: <28334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28334#issuecomment-327674000
X-GitHub-Login: tsaeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed after the upgrade to 6.0-20170729, tig used in a zsh session with TERM=xterm-256color has display problems.  No crash, just that the graph is visually off.

Downgrading ncurses back 6.0 or upgrading to 20170902 fixed the issue I experienced.

I will submit a pr.
