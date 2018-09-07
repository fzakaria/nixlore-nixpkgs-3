From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] watchexec: darwin support
Date: Fri, 07 Sep 2018 12:19:20 +0000
Message-ID: <46311.c419422013@nixpkgs.nixlore.dev>
In-Reply-To: <46311@nixpkgs.nixlore.dev>
References: <46311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46311#issuecomment-419422013
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git remote add upstream https://github.com/NixOS/nixpkgs
git fetch upstream master
git checkout upstream/master
git checkout -b watchexec
git cherry-pick a999c36b18a07a780f651d696c14ab701faf3d35
git push origin watchexec
```

And then create a new pull request from the watchexec branch.
