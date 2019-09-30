From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] drop obsolete ghcjs 8.4.x version
Date: Mon, 30 Sep 2019 10:54:52 +0000
Message-ID: <70053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70053
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 8.4.x version of ghcjs hasn't compiled successfully in ages, so I reckon it's unused. The even older code in pkgs/development/compilers/ghcjs is unused entirely; it's not even referenced in Nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70053
base-commit: b443d2cd66588cb639a509e97db844259374c9b6
