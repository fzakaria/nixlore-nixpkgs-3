From: "cwelik67" <cwelik67@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pelikan-na-rowerze: init at 0.1.0-unstable-2026-12-25
Date: Fri, 25 Dec 2026 01:14:38 +0000
Message-ID: <607098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607098
X-GitHub-Login: cwelik67
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hand-written SVG of a pelican riding a bicycle (Santa hat included), rendered by an own tiny SVG renderer written in C on SDL3. No SVG library: parses rect/circle/ellipse/polygon/line/path itself.

Source: https://github.com/cwelik67/pelikan-na-rowerze

Tested locally with the upstream flake: `nix build .#pelikan-na-rowerze` and headless `--screenshot` render verified. Merry Christmas!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607098
base-commit: 9e4891880d2370e659509e32c8e5c2295bc96e22
