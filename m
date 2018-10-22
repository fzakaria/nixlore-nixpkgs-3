From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Getting Python Extensions to GDB
Date: Mon, 22 Oct 2018 07:11:37 +0000
Message-ID: <48809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48809
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GDB supports python extensions: https://devguide.python.org/gdb/

This is not the same as the python support, but this allows access to commands like `py-bt`.

This means you can actually stacktrace and inspect the Python application source code, not just the Python interpreter.

However there's no information on how to get this in NixOS. The gdb derivation doesn't seem to have any information on this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48809
