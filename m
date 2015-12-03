From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drop LD_LIBRARY_PATH for opengl programs
Date: Thu, 03 Dec 2015 17:44:15 +0000
Message-ID: <11434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11434
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal:
- Make a mesa setup-hook: find opengl programs in $out, fix rpath to point to `/run/opengl-driver` (or `/run/opengl-driver-32`).
- Drop `LD_LIBRARY_PATH`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11434
