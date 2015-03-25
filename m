From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Easy to check to be unquestionably good changes
Date: Wed, 25 Mar 2015 18:01:55 +0000
Message-ID: <6968.c86150615@nixpkgs.nixlore.dev>
In-Reply-To: <6968@nixpkgs.nixlore.dev>
References: <6968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6968#issuecomment-86150615
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij, all I know is that I would have merged https://github.com/oxij/nixpkgs/commit/19013434e7c483a1e483540040105a76e924b772 within seconds without batting an eye. Unfortunately, I can't do that because the commit is mixed up with lots of other changes. The difference is that now I have to feel comfortable merging _all of them_ before I can press that button. If these commits had been submitted separately, then it would be easier for collaborators to cherry-pick those changes.

Also, what I meant to convey with the term "unrelated" is that these patches for the most part don't depend on another. There is no dependency between them in the sense that B cannot be merged unless A has been merged first, etc. If that were the case, then submitting A and B together might be a good idea. In this PR, however, most of the commits stand on their own and can be merged independently of each other.
