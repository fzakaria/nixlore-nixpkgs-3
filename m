From: "vipinus" <vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] discord: 1.0.173 -> 1.0.174
Date: Wed, 16 Dec 2026 11:47:41 +0000
Message-ID: <603160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603160
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216114741.0L-eV8FpVII5KhLycSqz33syAdESNdgM2jOTgX5Ndz8@z>

Updates the Discord stable Linux build from 1.0.173 to 1.0.174.

Source entries were taken from Discord's distributions API (the same data `pkgs/by-name/di/discord/update.py` generates).

### Testing

- `NIXPKGS_ALLOW_UNFREE=1 nix-build -A discord --impure` succeeds on `x86_64-linux` (built `/nix/store/2z9ndp9cixgnrzlxp6pr9x6fka4611cb-discord-1.0.174`).


Prepared with AI assistance (DeepSeek agent) at the request of @vipinus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603160
base-commit: 4050be55ab9c4cecbdb2cfa7c216a963e252056b
