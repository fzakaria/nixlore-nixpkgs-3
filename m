From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Load PulseAudio's module-device-manager only for KDE
Date: Thu, 04 Feb 2016 11:02:48 +0000
Message-ID: <12811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12811
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://lists.freedesktop.org/archives/pulseaudio-discuss/2016-February/025385.html. tl;dr: on non-KDE systems it causes weird behavior with streams not respecting fallback devices.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12811
base-commit: 23beba49945800f0042899bfbb97b5b2101a629f
