From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scikit-build: fix test bug on python3.8
Date: Fri, 27 Mar 2020 22:10:18 +0000
Message-ID: <83526.c605336075@nixpkgs.nixlore.dev>
In-Reply-To: <83526@nixpkgs.nixlore.dev>
References: <83526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83526#issuecomment-605336075
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're welcome!

> I can also squash these two commits, just wanted to keep logically separate.

Under most circumstances I'd agree, but since your patch is really just limited to the patches section, and the diff is still quite readable even all taken as 1 commit, and since we're about to cherry-pick it onto another branch, I'd say squash it in this case.
