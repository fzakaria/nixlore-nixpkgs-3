From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] coreutils: fix tests failing on f2fs
Date: Sat, 26 May 2018 04:53:45 +0000
Message-ID: <40719.c392236663@nixpkgs.nixlore.dev>
In-Reply-To: <40719@nixpkgs.nixlore.dev>
References: <40719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40719#issuecomment-392236663
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji just to be clear, what's the correct way of rebasing?

After forking, I did
```bash
git clone git@github.com:voobscout/nixpkgs.git
cd nixpkgs
git remote add upstream https://github.com/NixOS/nixpkgs.git
git fetch upstream
git rebase upstream/master
```
Added my changes and committed. What went wrong?
