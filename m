From: "darklajid" <darklajid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs: bump pidginsipe a couple years forward
Date: Wed, 07 May 2014 10:50:00 +0000
Message-ID: <2554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2554
X-GitHub-Login: darklajid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pidgin-sipe failed to build due to deprecation warnings.
The included version is from 2011, a simple bump and updating the sha256 seems to be enough to make it work again (builds locally whereas it previously didn't. Haven't tested the _functionality_ yet, since my server's currently unavailable).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2554
base-commit: cdf7d6a66f67f2498faa0dd698b1e14481ffbf69
