From: "desiderius" <desiderius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.elasticsearch: remove dependencies
Date: Tue, 01 Dec 2015 08:45:22 +0000
Message-ID: <11376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11376
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the pyyaml and pyaml dependencies. They are only used in
the unit tests and pyaml is marked as Python 2 only.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11376
base-commit: 0fd54ec333539db94477eafed3b8f878473dc428
