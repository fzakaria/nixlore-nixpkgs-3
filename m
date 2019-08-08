From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scikits-odes: init at 2.4.0
Date: Thu, 08 Aug 2019 15:10:00 +0000
Message-ID: <64195.c519560293@nixpkgs.nixlore.dev>
In-Reply-To: <64195@nixpkgs.nixlore.dev>
References: <64195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64195#issuecomment-519560293
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. It would have been nice if we heard back from LLNL/sundials about the patches we sent upstream, but their repo seems to be only code dumps of release snapshots so far, so I don't really see if and how patches are merged in :cry:

I did not yet include the patch from https://github.com/LLNL/sundials/pull/21 to remove test flakiness into this PR. It doesn't apply cleanly on `sundials_3` (which we need for scikits-odes until https://github.com/bmcage/odes/issues/98 is solved).

I really hope LLNL/sundials is moving development to github soon as indicated on https://github.com/LLNL/sundials/pull/8#issuecomment-458289025 - a sundials 3 branch containing a rebased patch would be really cool - nixpkgs policy is to not include patches into nixpkgs directly, but fetch them if possible…
