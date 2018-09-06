From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disable parallel building for backpack packages
Date: Thu, 06 Sep 2018 15:48:28 +0000
Message-ID: <46164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46164
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to @alexbiehl, who got it from @ezyang, we can't do parallel building when we have multiple indefinite libraries that are parallel in the dependency tree. We should probably just disable it altogether for backpack.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46164
