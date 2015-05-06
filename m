From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add wpa_supplicant p2p patch (important fix for wifi users)
Date: Wed, 06 May 2015 17:13:38 +0000
Message-ID: <7731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7731
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wpa_supplicant 2.4 appears to have a serious bug that makes impossible
to use wifi for some number of people.

(See https://bbs.archlinux.org/viewtopic.php?id=196584 for an example)

It was resolved in a patch for the to-be-released
2.5 (http://w1.fi/cgit/hostap/commit/?id=8a78e227df1ead19be8e12a4108e448887e64d6f),
which it seemed worth it to cherry-pick here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7731
base-commit: cb9a681131cc31d1393864679d1d493d4728630b
