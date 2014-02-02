From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update virtualbox/guest additions to 4.3.6
Date: Sun, 02 Feb 2014 11:11:37 +0000
Message-ID: <1663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1663
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous guest additions are no longer compatible with current version of virtualbox which makes it a pain to play with NixOs in a vm.... so bump to 4.3.6?

The vboxsf module was not getting loaded when the virtualbox service is enabled, so fixed that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1663
base-commit: e4c64d1e17fa198c091401315f9df873aaac2f6e
