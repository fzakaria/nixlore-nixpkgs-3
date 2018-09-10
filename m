From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 10 Sep 2018 13:29:33 +0000
Message-ID: <46453.c419912128@nixpkgs.nixlore.dev>
In-Reply-To: <46453@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#issuecomment-419912128
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk Hmm, I usually don't like introducing bad code into nixpkgs. I'll see if I can refactor it in the next couple days. If I can't, then we should probably merge this, as it clearly fixes a bug and potentially lots of frustration. Also this might need backporting

Also pinging @ElvishJerricco who introduced the function originally in https://github.com/NixOS/nixpkgs/pull/36393
