From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trezord: 2.0.14 -> 2.0.19 and nixos/trezord: revised and updated udev rules
Date: Tue, 18 Sep 2018 19:38:41 +0000
Message-ID: <46656.c422522326@nixpkgs.nixlore.dev>
In-Reply-To: <46656@nixpkgs.nixlore.dev>
References: <46656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46656#issuecomment-422522326
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Also for backports it might be a good idea to confirm if it is a backward-compatible release with notable bugfixes (or if it is a not-fully-compatible release with major bugfixes — vulnerabilities or just major bugs, doesn't matter).
>Thanks, should I close this pull request and open a new one with all your comments incorporated?

GitHub allows force-pushes to PR branches; it definitely allows to edit the caption and the description of the PR.

>> Also, I guess in general for small changes that are easy to review all at once having just one commit is OK, having a commit per step is also OK, but having a commit with a mistake and a separate commit with a fix is considered undesirable.
>On IRC, I was told to make separate commits when updating separate files so it would be easier to track the changes. Sorry for that. Is there anything more I should do in order to speed up the potential merge? Thanks.

Separate commits per small change is a fine development practice, I was only talking about a pure typo-fix as a separate commit. When larger changes are requested, some people seem to prefer a force-push with a logical representation of the resulting set of changes and some prefer additional commits with new changes (so the old changes are kept intact), it depends on the people involved.
