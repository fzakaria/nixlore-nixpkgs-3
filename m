From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minidlna 1.1.4
Date: Fri, 03 Jul 2015 21:09:27 +0000
Message-ID: <8624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8624
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- gettext is needed to build
- Switched to using non-legacy ffmpeg.
- Removed ffmpeg stuff from include path since it causes build errors related to a time.h header.
- Removed unneeded patch.
- Adjusted NixOS service due to the binary being renamed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8624
base-commit: f3bd64120392a63c14de512f06adc2284e10c617
