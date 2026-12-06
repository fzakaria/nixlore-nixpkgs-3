From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] t3code: 0.1.8 -> 0.1.17
Date: Sun, 06 Dec 2026 12:41:10 +0000
Message-ID: <589125.c7457562225@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125#issuecomment-7457562225
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206124110.I6D7_vkscV-wFhgyuvV6bR8xBjRCoIDXa5qmmQKstm8@z>

> Merge this then proceed to 0.1.14 as yours

sure we can do that, but I believe we should have each merge be fully working. If we merge this PR first, #582297 still persists.

Also superseding PRs is a common ritual here, especially when a PR didn't merge while a new version is out. I did that with `voxtype` package previously.

> otherwise have tl undergo same eeview that this has?
> "otherwise it'll have to go the same review that this has?"

I cherry picked your change as it is with you as the co-author on the commit, the reviewers can see that it's the same change and only review the new changes.

Also feel free to takeover my PR's changes into this PR and update it to 0.1.14. I would close my PR if you feel like doing that. : )

Edit: I replied assuming @jakob1379 as the author of the PR, my bad. I meant "Also feel free to takeover my PR's changes into this PR and update it to 0.1.14" this for @iamanaws
