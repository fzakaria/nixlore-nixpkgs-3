From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulseaudio: system user and group changed to pulse.
Date: Wed, 06 May 2015 09:49:37 +0000
Message-ID: <7727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7727
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pulseaudio couldnt be started in system-wide mode because the user and group pulseaudio couldn't be found.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7727
base-commit: b5eca243de40b20a2e39ef46bd3eb0432e13b3cd
