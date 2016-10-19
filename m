From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] league-of-moveable-type: fix raleway integration
Date: Wed, 19 Oct 2016 13:24:20 +0000
Message-ID: <19688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19688
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The raleway fonts need to be copied from their /share folder to be
included properly.

Found out that I could test it via `fc-list | grep -i rale`, and everything seems to work now.
cc @Mic92 since you merged the first PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19688
base-commit: 3926d235d50bb54634184671942011e08d34f533
