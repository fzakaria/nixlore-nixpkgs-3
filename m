From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Google hangouts: Bump to 5.4.2.0
Date: Tue, 08 Jul 2014 20:45:36 +0000
Message-ID: <3213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3213
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified working with Firefox, however it hangs Chromium v37 (current dev) because of the LD_PRELOAD and while it doesn't hang Chrome v35 (current stable) I'm not sure that it works in there.

OTOH, Chromium 37 seems to have video calling without the plugin (just install the extension) so then it isn't needed any more.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3213
base-commit: 1e5528c15ae9503c271b89dd4780167a369747c9
