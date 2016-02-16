From: "desiderius" <desiderius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.python3pika: disable unit test
Date: Tue, 16 Feb 2016 12:00:44 +0000
Message-ID: <13028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13028
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests adds dependencies to pyev, tornado and twisted (and twisted is disabled for Python 3).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13028
base-commit: c3f7b6bcf02cd1490bbe0dfa6baf7c1520e37ca5
