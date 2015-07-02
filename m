From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texLiveAuctex: init at 11.88
Date: Thu, 02 Jul 2015 23:58:46 +0000
Message-ID: <8609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8609
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds latex-preview for texLive, which is disabled in the default auctex derivation (and which texLiveAggregationFun expects to be found in $out/texmf-dist, which must exist before configuration).

Just tell, if this would be better declared in some other way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8609
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
