From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] Ghostscript and CUPS updates
Date: Wed, 13 Jan 2016 18:36:21 +0000
Message-ID: <12368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12368
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bumps our `ghostscript`, `qpdf` and `cups`-related packages (they are somewhat related and I thought to test them in one go). Notice that while I have tested `ghostscript` somewhat and some of its reverse dependencies, I haven't done so for `cups` yet because of a much more massive rebuild. I need to at least test it on my system and actually print something to be safe.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12368
base-commit: 85628148de308b96744986f44ef0d05807125082
