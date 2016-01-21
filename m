From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] packer: 0.7.5 -> 0.8.6
Date: Thu, 21 Jan 2016 23:19:48 +0000
Message-ID: <12533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12533
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me 2 hours to package this thing.

First I cribbed the homebrew package dependencies. Wrote a little script for that.
Then I had 5 iterations with missing dependencies, trying to find the right version of the amazon SDK and such.

It compiles on OSX but that's as far as I've tested it for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12533
base-commit: b39c51a362fedfcb390a28f9f78f17f38a2f949d
