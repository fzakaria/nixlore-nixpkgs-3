From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cudatoolkit: add version 7.5
Date: Thu, 31 Dec 2015 12:55:45 +0000
Message-ID: <9797.c168190864@nixpkgs.nixlore.dev>
In-Reply-To: <9797@nixpkgs.nixlore.dev>
References: <9797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9797#issuecomment-168190864
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been two other PRs for updating to 7.5 already, but no more comments about this issue (why 7.0 -> 7.5 breaks the IDE). If people really want 7.5, I guess we can merge this PR and add a warning (comment) that the IDE is broken.

But I don't think we should move the "cudatoolkit" attribute from 7.0 to 7.5 until the IDE works properly.

Thoughts?

CC @edolstra, @anderspapitto, @spwhitt.
