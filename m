From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost: use ${python.interpreter} rather than ${python}/bin/python
Date: Sat, 25 Apr 2015 21:06:00 +0000
Message-ID: <7573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7573
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, the `boost_python` library fails to build against python 3.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7573
base-commit: ff12c3274a1d6ed5995ed752e464d691e57c1819
