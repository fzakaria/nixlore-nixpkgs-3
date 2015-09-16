From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pitivi outdated
Date: Wed, 16 Sep 2015 21:41:35 +0000
Message-ID: <9894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9894
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the current version (0.93) doesn’t start.

I tried just updating to 0.94, but apparently they have moved to `python3` and just replacing `pythonPackages` with `python3Packages` leads to some runtime dependencies missing.

cc @iyzsong

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9894
