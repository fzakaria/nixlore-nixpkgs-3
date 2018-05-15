From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.4 -> 0.0.5
Date: Tue, 15 May 2018 12:57:14 +0000
Message-ID: <40517.c389156675@nixpkgs.nixlore.dev>
In-Reply-To: <40517@nixpkgs.nixlore.dev>
References: <40517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40517#issuecomment-389156675
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a backport, please `git cherry-pick -x` the original commit from `master` so we can track the origin of this change.

In the future, if a change needs backporting, please mention that in your original PR. In most cases the person merging it can do the backport right away, so there's no need for a second PR.
