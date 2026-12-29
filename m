From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.117.0 -> 0.118.0
Date: Tue, 29 Dec 2026 20:02:45 +0000
Message-ID: <605348.c8198211197@nixpkgs.nixlore.dev>
In-Reply-To: <605348@nixpkgs.nixlore.dev>
References: <605348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605348#issuecomment-8198211197
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229200245.CHwnRmYlc-KS3xkRjmYLAeB_mKm1mCVupzRUBEaqKK4@z>

To solve merge conflict https://github.com/NixOS/nixpkgs/commit/2c1feed32d4ef85c62e4298c448a2056e8caae94 needs to be reverted.

~~What is the better approach:~~
~~- some committer pushing to this PR~~
~~- opening a new PR superseding the current one~~

~~I could do the latter if that's the desired route.~~

While having a closer look I noticed there is one more obsolete patch and a tiny style lint `nib` pointed out, so I'll go ahead and prepare a PR to solve the conflict.

Edit: new PR https://github.com/NixOS/nixpkgs/pull/609102
