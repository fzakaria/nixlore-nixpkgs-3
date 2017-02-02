From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs25Macport: use newer icons
Date: Thu, 02 Feb 2017 22:37:36 +0000
Message-ID: <22389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22389
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This gives emacs25Macport the newer purple icon from the Cocoa port instead of the wildebeest one from the Mac port. I prefer the purple one, but perhaps not everyone agrees?

The [homebrew formula](https://github.com/railwaycat/homebrew-emacsmacport) has a bunch of options to specify all of the different icons you could want. We can certainly add options if this is contentius, but to me it seems like over kill.

I'm not sure why @mituharu has kept the wildebeest icon for so long. Perhaps to make it easier to differentiate the Mac port from the Cocoa port?

Also, I can update emacs24Macport if anyone is interested. emacs24 has been removed from nixpkgs, however, so it's probably going to get removed as well.

Note: I have not tested this on a non-retina macOS setup. Could someone with one verify that this does not break anything in their setup?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22389
base-commit: a5a4b134f31a887a24bf91e642cc9e12c3cf438e
