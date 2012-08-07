From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Add IntelliJ IDEA CE version 11.
Date: Tue, 07 Aug 2012 04:58:40 +0000
Message-ID: <89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source distribution static binaries of fsnotifier and fsnotifier64 are patched.
This can be improved: I'm not sure of the best way to fetch patch both the 32bit and 64bit versions. Only the one that is assumed to be picked by the idea.sh is patched.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89
base-commit: ad057db2d61aa1013a7b06a26d7e2167d8224be8
