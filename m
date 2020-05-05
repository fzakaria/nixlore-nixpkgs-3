From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.version: change pre-git to post-git on the release branch
Date: Tue, 05 May 2020 17:14:00 +0000
Message-ID: <86313.c624187973@nixpkgs.nixlore.dev>
In-Reply-To: <86313@nixpkgs.nixlore.dev>
References: <86313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86313#issuecomment-624187973
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about having something like `lib.release.isReleased`, which is true on the release branches, but false on master? Then this can be used to conditionally set `pre` or `post`, and also other things if necessary.
