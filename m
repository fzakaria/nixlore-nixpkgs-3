From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dnschain: allow different bind and external addresses
Date: Sat, 03 Jun 2017 10:31:38 +0000
Message-ID: <26346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26346
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
As in the title. Currently the special TLD .dns is unusable unless you bind to a publicly routable address.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26346
base-commit: b520c30d9ece95b8c64caf6691db99d486e08717
