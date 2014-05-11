From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow nix-env -i to be interrupted using Control-C
Date: Sun, 11 May 2014 05:58:23 +0000
Message-ID: <2608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2608
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes I start extremely large installs, but forget to use `-j8`.  I then find that I cannot interrupt `nix-env` with Control-C.  I am forced to `kill -9` it from another shell.

It would be very convenient if nix-env responded to Control-C in a sane way, by cleaning up temporaries and safely shutting down.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2608
