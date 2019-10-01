From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: use wrapQtAppsHook for the client
Date: Tue, 01 Oct 2019 08:14:15 +0000
Message-ID: <66550.c536922949@nixpkgs.nixlore.dev>
In-Reply-To: <66550@nixpkgs.nixlore.dev>
References: <66550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66550#issuecomment-536922949
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK. I am feeling a little disappointed at the course of events here. I do not think that both PRs should have remained open; I believe that ideally either @samueldr should have closed theirs, or they or another maintainer should have asked me to close this one, in order to to ensure that further discussion and work continued in a single place rather than being confusingly fragmented.

Indeed it did get a little messy.
From my perspective, as an integrator, neither of the changes purposed actually moved along with the changes that needed to happen for me to integrate them. So when I got the time today I finished https://github.com/NixOS/nixpkgs/commit/c52b5b8a5d3319e7e0321c57c9435b32de824cf2 (why it says co-authored). In the end the same goal was achieved, it's not broken, but I do understand the means to this weren't optimal. @Shados In the future I'll take extra measure to give direction to changes with competing PRs.
