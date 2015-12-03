From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Depending on a python package without adding it to PYTHONPATH
Date: Thu, 03 Dec 2015 03:16:43 +0000
Message-ID: <11423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11423
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a python package whose `bin` folder I need in my PATH, but is otherwise not imported as a python module. It also has different versions of dependencies than the rest of my things, which causes `catch_conflicts.py` to complain that I have mismatched dependency versions.

Is it possible to achieve this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11423
