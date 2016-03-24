From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 16.03-beta tag isn't picked up by git describe
Date: Thu, 24 Mar 2016 12:02:22 +0000
Message-ID: <13737.c200804755@nixpkgs.nixlore.dev>
In-Reply-To: <13737@nixpkgs.nixlore.dev>
References: <13737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13737#issuecomment-200804755
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But still, master will show as it's `16.03-branch-off`.

Huh? I'm not sure what you mean. `master` says: `16.03-branch-off-1424-g1f8ffdd`, which means it's 1424 commits beyond the point where 16.03 has been branched off. What's wrong with that?

> `16.03` release won't be seen as really it will be tagged in another branch.

I don't think a tag of that name exists -- and arguably it shouldn't, because there is no such thing as a "16.03 release" because we're continuously developing it. Am I missing something? Anyhow, if `git describe` is run in the release branch, then the result is `16.03-beta-302-gb314616`.

> So then we tag master with `something-alpha`?

No, I don't think we should. What would that accomplish?

> I was at first all for tagging, but now it's becoming a bikeshedding waste of time - we have so much better things to fix.

Well, if you don't care about discussing this issue, then why don't you just ignore it? It's not like those tags will be visible and/or of any interest to anyone except a small fraction of the core developers.
