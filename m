From: "vipinus" <vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] naver-whale: init at 5.41.429.7-1
Date: Wed, 16 Dec 2026 12:17:17 +0000
Message-ID: <603174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603174
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Naver Whale web browser from the vendor's official Debian package.

- Package: `naver-whale`
- Version: 5.41.429.7-1
- License: unfree (binary redistribution)
- Runs the vendor binary in `buildFHSEnv`, with its own desktop entry and icons.

### Testing

- `NIXPKGS_ALLOW_UNFREE=1 nix-build -A naver-whale --impure` succeeds on `x86_64-linux`.
- `naver-whale --version` reports `Whale 5.41.429.7`.

Prepared with AI assistance (DeepSeek agent) at the request of @vipinus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603174
base-commit: fda8e415709baba6e38eb74fe7cca1f47f36ff4a
