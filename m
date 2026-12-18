From: "DiogoAlbq" <DiogoAlbq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ra: init at 0.1.0
Date: Fri, 18 Dec 2026 16:23:19 +0000
Message-ID: <604281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604281
X-GitHub-Login: DiogoAlbq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162319.CsHss6i60mdRpejcfFtiHGwYzm3-4AnEZdqo7hF68dI@z>

Initial package for **Ra** (https://github.com/DiogoAlbq/Ra), a Steam launch wrapper and GPU tuning/telemetry suite for Linux.

## Things done

- Added \pkgs/by-name/ra/ra/package.nix\ and \pkgs/by-name/ra/ra/Cargo.lock\.
- Verified build and unit tests locally with \
ix-build -A ra --no-out-link\ on \x86_64-linux\ (10/10 Rust unit tests passed).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604281
base-commit: 0b071e6606f4a504f6c0648a83f48543fd083a36
