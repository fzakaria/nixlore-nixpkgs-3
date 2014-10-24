From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos tests for desktops
Date: Fri, 24 Oct 2014 10:14:38 +0000
Message-ID: <4651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4651
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 384mb of ram is starting to be a little for tests, in particular when running the gnome test only 7mb are left free.
Currently it's hardcoded in https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/Machine.pm.
It should be instead specified test-by-test, or just bumped to 512mb.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4651
