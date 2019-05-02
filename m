From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Thu, 02 May 2019 19:13:55 +0000
Message-ID: <60732.c488796094@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-488796094
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, then those two packages are currently not compliant.

Yes, we should make a list of the modules with this issue!

> Would that include a solution for this problem? [#60732 (comment)](https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-488606670)

Seems like it would to me. I'm imagining the rule could be something like don't reuse an ID unless it is for the same user name.
