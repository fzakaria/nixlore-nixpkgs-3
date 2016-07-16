From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: fix etc priority
Date: Sat, 16 Jul 2016 07:32:57 +0000
Message-ID: <16730.c233117600@nixpkgs.nixlore.dev>
In-Reply-To: <16730@nixpkgs.nixlore.dev>
References: <16730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16730#issuecomment-233117600
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the PR is becoming a real mess.

So this was based on staging, and it was merged but for some reason the PR is still open.
Then staging was merged to master and then reverted by cfc0a54 on master only.

So it is applied on staging, applied and reverted on master, and I wrongly rebased it on master so there are hundred something commits that don't belong here.

But as the same time as it is not reverted on staging it generates conflicts if I try to apply it on the latest staging.

What can be done from here? revert 1e53d4a on this PR and adding the new changes on top of that?
