From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs/firecracker: init at 0.12.0
Date: Fri, 21 Dec 2018 01:22:47 +0000
Message-ID: <52603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52603
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently uses a binary-only package, since building
jailer/firecracker all on their own is somewhat complex from my
attempts.

This will later be changed into a source-only build, ideally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52603
base-commit: a2389cc3185ac81d0ed7bffc2d3ff6e48eb4ccf4
