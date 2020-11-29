From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Sun, 29 Nov 2020 17:39:00 +0000
Message-ID: <87661.c735429384@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-735429384
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main concern with "this is too complicated for a single switch" is that it has the potential to result in perfection being the enemy of "good enough" in many cases.

As for the options themselves and what such a scale would look like I believe is useful research and exploration in itself.

Abandoning an idea because we know that it's likely an 80/20 solution to improve the status quo while waiting for upstream to eventually do all the "Right Things"™ feels premature to me.  There is real value in exploring this space and I thought the PR was an excellent start to this conversation.
