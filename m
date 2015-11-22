From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] e19.efl: remove dependency on VLC
Date: Sun, 22 Nov 2015 20:48:04 +0000
Message-ID: <11215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11215
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

efl does not actually use VLC, except via emotion_generic_players. That package is covered by e19.emotion which already depends on VLC.

See: https://www.enlightenment.org/download#Dependencies

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11215
base-commit: c89f058b4aeab7607936c5c9a2308dca74c0bd25
