From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git tags for NixOS releases
Date: Thu, 01 Oct 2015 07:01:43 +0000
Message-ID: <9009.c144638760@nixpkgs.nixlore.dev>
In-Reply-To: <9009@nixpkgs.nixlore.dev>
References: <9009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9009#issuecomment-144638760
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I don't care whether that `git describe` output has some super profound meaning or not. I just want the branching point tagged so that `git describe` gives me _some_ notion of how many commits have occurred since the last release. I realize that this number is no accurate measure for anything, really, but I'd still like to have it.

We could tag the branch point with some other name, like `15.09-split-off` or maybe `15.09.x`.
