From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: 0.4.5 -> 0.6.0
Date: Wed, 15 Aug 2018 11:42:25 +0000
Message-ID: <45041.c413173475@nixpkgs.nixlore.dev>
In-Reply-To: <45041@nixpkgs.nixlore.dev>
References: <45041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45041#issuecomment-413173475
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that this PR was based on `release-18.03`. It should have been based on master.

`release-18.03` is a release support branch. Only minor package updates and bugfixes should be pushed there. `master` is the "rolling release" branch from which the next release will be cut.

I'll fix this for you, no big deal. I should have paid more attention before merging. Just remember it next time :)
