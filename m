From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-hardkernel: 4.14.66-147 -> 4.14.69-148
Date: Mon, 17 Sep 2018 19:21:45 +0000
Message-ID: <46791.c422138156@nixpkgs.nixlore.dev>
In-Reply-To: <46791@nixpkgs.nixlore.dev>
References: <46791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46791#issuecomment-422138156
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qolii in addition to changing base to `staging` for the PR (you did that), you need to rebase your branch on `staging` locally and force-push to github. Before you do that, you get lots of unwanted commits because github looks for the common ancestor of your PR branch and staging...

However, I think this PR can be merged into master, the number of rebuilds isn't too high.
