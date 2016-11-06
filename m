From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] network interfaces: Reduce the start rate limit interval from 10 to 3 seconds
Date: Sun, 06 Nov 2016 15:41:20 +0000
Message-ID: <20222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20222
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Sometimes, network connections fail a few times before they're stable. During boot, I don't want to have to wait 10 seconds in between attempting each phase of establishing a stable ethernet connection. So this lowers that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20222
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
