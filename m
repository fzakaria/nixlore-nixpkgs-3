From: "MaddieM4" <MaddieM4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] New package for ALSA volume tray applet, pnmixer
Date: Sun, 24 Aug 2014 02:05:42 +0000
Message-ID: <3749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3749
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First contribution to nixpkgs, which is pretty exciting. Then again, this was a really smooth and easy process, and I'm already using the package locally, so I'm _somewhat_ confident I haven't buggered everything.

https://github.com/nicklan/pnmixer

You'll notice there are some compilation options that are not exposed by my package - using gtk2, for example, or disabling the usage of libnotify. I considered adding support for these, but it probably makes more sense to wait for someone else to scratch their own itch, thus proving there's anyone who cares. Plus, the more complexity in a single PR, the more likely for things to be subtly wrong - right now, it's nice and simple as it is.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3749
base-commit: 85ec51a4ff0b606d00466d0a882bc0cc6be694bb
