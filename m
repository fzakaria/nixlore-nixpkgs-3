From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update `gomuks` to a newer revision
Date: Fri, 28 Jun 2019 06:39:09 +0000
Message-ID: <63884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63884
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Looks like the current `gomuks` is 9+ months old.

I took a crack at just updating the rev and sha256, but it looks like it might need a bit more attention (maybe just switching the derivation over to using the Go module functionality?).

Leaving this mostly as a reminder to come back and look at this again soon.


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63884
