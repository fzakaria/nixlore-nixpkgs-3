From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move bootstrap binaries to nixos.org
Date: Tue, 08 Apr 2014 20:10:34 +0000
Message-ID: <2175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2175
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 986f36194650e2a41451cbfb9f29ce1c66a62df3, we've been using `<nix/fetchurl>` to "fetch" the initial `fetchurl` bootstrapping binaries from the local filesystem. Now that that's been in place for a while, we should put those on nixos.org, change the URLs, and remove those binaries from the tree.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2175
