From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trunk-combined fails to run (error: access to URI 'http://database.clamav.net/main.cvd' is forbidden in restricted mode)
Date: Mon, 17 Dec 2018 17:20:57 +0000
Message-ID: <52446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52446
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The new clamav test, 6433f3b13b11c403065b86d43bb1d3ccceba6b71, fails and blocks trunk-combined (at least that what it looks like):
https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors

cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52446
