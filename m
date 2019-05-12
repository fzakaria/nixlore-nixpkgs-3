From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DESCRIPTION CHANGE ONLY- NO CHECKS NEEDED.
Date: Sun, 12 May 2019 08:30:05 +0000
Message-ID: <60610.c491576013@nixpkgs.nixlore.dev>
In-Reply-To: <60610@nixpkgs.nixlore.dev>
References: <60610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60610#issuecomment-491576013
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review per https://nixos.org/nixpkgs/manual/#reviewing-contributions-package-updates

##### Reviewed points

- [x] package name fits guidelines (*no change*)
- [x] package version fits guidelines  (*no change*)
- [x] package build on `x86_64-linux` (*build recipe not changed, evaluates to same hash*)
- [ ] executables tested on ARCHITECTURE (*no executables*)
- [ ] all depending packages build

##### Possible improvements

- While I consider myself a novice in hacking nixpkgs, the commit's message looks a bit sparse to me. I'd recommend "hanazono font: expand package description".
- It appears to me that the title of the pull request should be reworded likewise. The current title gives no hint on the actual pull request's content, so it's easily overlooked when browsing the list of pull requests. However, I'd consider this change to be optional, as the pull request's text will not be recorded in nixpkgs's git history, but the commit will.

##### Comments

- Tested after rebasing onto current nixos-unstable channel (bc94dcf500286495e3c478a9f9322debc94c4304).
- I like this commit. I consider documentation very important.
- Notifying hanazono maintainer: @mathnerd314
- Note that I cannot comment on the correctness of the new description.
