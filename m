From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trezord: 2.0.14 -> 2.0.19 and nixos/trezord: revised and updated udev rules
Date: Tue, 18 Sep 2018 17:01:35 +0000
Message-ID: <46656.c422471025@nixpkgs.nixlore.dev>
In-Reply-To: <46656@nixpkgs.nixlore.dev>
References: <46656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46656#issuecomment-422471025
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm. Probably: put something into the PR caption for non-master PRs (because GitHub UI makes it annoying to navigate three same-name adjacent-numbered PRs).
> 
> Also for backports it might be a good idea to confirm if it is a backward-compatible release with notable bugfixes (or if it is a not-fully-compatible release with major bugfixes — vulnerabilities or just major bugs, doesn't matter).
> 
Thanks, should I close this pull request and open a new one with all your comments incorporated?

> Also, I guess in general for small changes that are easy to review all at once having just one commit is OK, having a commit per step is also OK, but having a commit with a mistake and a separate commit with a fix is considered undesirable.

On IRC, I was told to make separate commits when updating separate files so it would be easier to track the changes. Sorry for that. Is there anything more I should do in order to speed up the potential merge? Thanks.
