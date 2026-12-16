From: "vipinus" <vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thorium-browser: init at 158.0.8127.41
Date: Wed, 16 Dec 2026 12:20:52 +0000
Message-ID: <603178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603178
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Thorium web browser (Chromium fork) from the upstream AVX2 AppImage build.

- Package: `thorium-browser`
- Version: 158.0.8127.41 (current Linux build; the M159 release currently ships Windows assets only)
- License: BSD-3-Clause
- Uses `appimageTools.wrapType2`, with the desktop entry and icons taken from the AppImage.

### Testing

- `nix-build -A thorium-browser` succeeds on `x86_64-linux`.
- `thorium-browser --version` reports `Thorium 158.0.8127.41`.

Prepared with AI assistance (DeepSeek agent) at the request of @vipinus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603178
base-commit: 768c2a66f0d8cdd4cef66495f9ec2779579bfe45
