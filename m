From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulseaudio.nix: user and group are now pulseaudio
Date: Wed, 06 May 2015 00:14:51 +0000
Message-ID: <7718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7718
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pulseaudio couldn't start in system mode because it was complaining:
"Failed to find user 'pulseaudio'."
"Failed to find group 'pulseaudio'."

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7718
base-commit: d13385caf3d7c1d9d346206037cb8d8e8bfb777c
