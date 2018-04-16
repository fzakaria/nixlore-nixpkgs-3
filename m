From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-review: 1.25.0 -> 1.26.0
Date: Mon, 16 Apr 2018 21:09:41 +0000
Message-ID: <39013.c381750323@nixpkgs.nixlore.dev>
In-Reply-To: <39013@nixpkgs.nixlore.dev>
References: <39013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39013#issuecomment-381750323
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my mind, test results are only valid/of interest for the version of the codebase that was actually tested. IMO, including test output pertaining to a different branch generally brings very little value for a cherry-pick. In this case the most important info is that it fixes a problem & that it's not just an arbitrary version bump.  It seems unlikely that the test results would differ materially between release & master, however ...
