From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Review request: Fixes for TCL packages.
Date: Sun, 09 Sep 2012 05:39:15 +0000
Message-ID: <127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether the license part is correct, but I guess we don't have any lawyers, do we?

For the rest, this are pretty much fixes for my initial packages around Tkabber, so I really felt the urge to fix what I've fucked up in the past.

For most of the Tcl parts, I'm still not sure whether it's not a better idea to handle all Tcl packages with a generic builder and in a central way like Perl or Python packages. But from searching the web, it seems that Tcl seems to get used less these days, so maybe something like that will just make sense to keep it as is until Tcl packages increase?

Do we have active Tcl programmers in the Nix(OS) camp?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127
base-commit: a9da133fdadf212b055c63e0b9f377f564775943
