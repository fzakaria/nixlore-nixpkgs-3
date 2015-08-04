From: "titanous" <titanous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: Enable DRM_LOAD_EDID_FIRMWARE
Date: Tue, 04 Aug 2015 20:39:01 +0000
Message-ID: <9116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9116
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows specifying `drm_kms_helper.edid_firmware` to work around displays that provide bad EDID data.

Documentation: https://www.osadl.org/Single-View.111+M5ec938a7b3b.0.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9116
base-commit: f12065cba6f190289084e973b4a150c05df1bacb
