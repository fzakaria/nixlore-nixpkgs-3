From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: restartIfChanged in systemd.user.services does not cause a daemon reload
Date: Mon, 29 Oct 2018 09:44:28 +0000
Message-ID: <49382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49382
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to https://github.com/NixOS/nixpkgs/issues/7326, we need to add a `daemon-reload` for user services that have `restartIfChanged` set when switching between system versions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49382
