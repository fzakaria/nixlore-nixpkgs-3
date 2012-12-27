From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Raspberry-Pi stdenvLinux support
Date: Thu, 27 Dec 2012 15:22:26 +0000
Message-ID: <234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the current armv5tel bootstrap runs fine there, it doesn't have hardfp, and uses the v5 instruction set.

So something more native to the pi, at least for hardfp, would be nice.

I keep the development over stdenv.updates at https://github.com/viric/nixpkgs/tree/pi-stdenv-updates .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234
