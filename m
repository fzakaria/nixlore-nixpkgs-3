From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gfortran: many versions
Date: Wed, 08 May 2019 08:26:58 +0000
Message-ID: <61130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61130
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a thread to gather feedback.  I see we have gfortran in five versions ATM, all being built on Hydra (for the two Linux platforms at least): 4.8, 4.9, 5, 6 and the default 7.  I see 8 is missing; I tried 9 would now build by the trivial copy&paste, so I expect we'll add that, but first I suggest revisiting the usefulness of the older versions &ndash; perhaps we should prune at least the set being built on Hydra?

/cc random people that might be interested: @markuskowa, @ttuegel, @dtzWill.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61130
