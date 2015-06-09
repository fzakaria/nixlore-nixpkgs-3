From: "knupfer" <knupfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixbld workers should be used in order
Date: Tue, 09 Jun 2015 20:25:33 +0000
Message-ID: <8253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8253
X-GitHub-Login: knupfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when installing stuff, it seems to me that the workers are used in random order (at least now I'm installing something with nixbld1, 2, 3 and 10). If they would be used in the proper order, one could identify in a glance how many workers are on work (approximately).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8253
