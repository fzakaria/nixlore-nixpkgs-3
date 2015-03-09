From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Use mktemp to create temporary files to hold ssh host keys and authorized keys
Date: Mon, 09 Mar 2015 18:32:45 +0000
Message-ID: <6732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6732
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I'm making the temporary files in $TMP which is /tmp.  I could also put them in /root, but I couldn't think of any reason why I should do that.  Have any preferences?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6732
base-commit: be5f4082fd817703e5ee17a2ebd2629811a56100
