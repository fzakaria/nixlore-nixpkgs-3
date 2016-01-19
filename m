From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] i3 service: added i3status and dmenu dependency
Date: Tue, 19 Jan 2016 00:49:10 +0000
Message-ID: <12463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12463
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improve default i3 experience by adding system packages:
- `i3status` to prevent `Error: status_command not found or is missing a library dependency (exit 127)` to be displayed in i3bar.
- `dmenu` as it is a default shortcut (`Mod1+d`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12463
base-commit: 3b381d37ee7d9a70e6e5f668966b7927353091f6
