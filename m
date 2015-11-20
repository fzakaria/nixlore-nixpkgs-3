From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GhostScript broken on Darwin
Date: Fri, 20 Nov 2015 10:40:29 +0000
Message-ID: <11165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11165
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I install ghostscript in the global environment and execute it, I get the following message.

``` sh
$ gs
dyld: Library not loaded: libgs.dylib.9.15
  Referenced from: /Users/svenkeidel/.nix-profile/bin/gs
  Reason: image not found
[1]    2272 trace trap  gs
```

Any idea how to fix this?

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11165
