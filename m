From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gstreamer-1 does not honor /etc/asound.conf; potentially breaking audio for machines with more than one sound card
Date: Fri, 14 Aug 2015 08:47:43 +0000
Message-ID: <9247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9247
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `master` version of Firefox can play Youtube videos fine, but audio doesn't work anymore. When I go back to an older version, the issue disappears, so I'm fairly confident that Firefox is the problem, not my system. Curiously enough, other sites like Vimeo can play audio -- it's just Youtube that's broken.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9247
