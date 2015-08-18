From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oidentd: listen on IPv6
Date: Tue, 18 Aug 2015 05:13:34 +0000
Message-ID: <9317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9317
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If IPv6 is enabled, run oidentd with `-a ::` so that it will listen and accept connections on IPv6 interface addresses.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9317
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
