From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dvdisaster: Apply debian's patches, fix desktop file and icons
Date: Mon, 27 Apr 2015 22:16:32 +0000
Message-ID: <7592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7592
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR makes it possible to build dvdisaster with Debian's patches and enable it by default. I find these patches very useful because they let you backup DVD-ROMs and encrypted DVDs. Apart from that I updated the meta attributes and add a desktop file.

Any suggestions for a better name? I think `enableSoftening` isn't the best name for it

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7592
base-commit: 999241a90721817bb3dd9c6e464974d201638be9
