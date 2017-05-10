From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Warn users when they try to install libraries into a profile?
Date: Wed, 10 May 2017 11:42:26 +0000
Message-ID: <25671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25671
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how exactly this would be done, but I think it would be useful to let users know that installing a library into a profile is unlikely to be what they want and that they should probably be using nix-shell instead. This would probably avoid a lot of confusion and repeated asking of the same question in various places. See #25637, #23039, IRC channel, mailing list…

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25671
