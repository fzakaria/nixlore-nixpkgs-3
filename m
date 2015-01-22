From: "wolftune" <wolftune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add per-package whitelisting for non-free packages
Date: Thu, 22 Jan 2015 15:02:57 +0000
Message-ID: <5899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5899
X-GitHub-Login: wolftune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unlike https://github.com/NixOS/nixpkgs/pull/5892 which is about licenses.

I appreciate that Nix blacklists non-free packages by default, but it's really unfortunate to have a single action to remove that blacklist, even on a per-license basis. Anyone who isn't 100% hard-core software freedom person will choose to remove the blacklist and then all packages will seem similar.

The ideal behavior is that the user should have to take some action each and every time they want to install a non-free package. That way, they receive warning about packages being non-free. I may decide that accepting non-free terms is ok for one particular package and would not want to otherwise ignorantly install anything else non-free.

Please support one-by-one whitelisting of non-free packages so that everyone can choose to install particular non-free packages but still be warned / blocked about any other non-free packages in the future.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5899
