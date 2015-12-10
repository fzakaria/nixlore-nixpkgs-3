From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] font-droid: fix srcs urls
Date: Thu, 10 Dec 2015 04:52:05 +0000
Message-ID: <11591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11591
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pin urls to a specific commitish, because in the case the font gets
an update hashes will change on the master and therefore break, as
@zimbatm pointed out in #11574.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11591
base-commit: 34e1b71c622e259b03205f4b3da2c54056161363
