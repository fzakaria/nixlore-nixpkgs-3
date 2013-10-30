From: "kowey" <kowey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libusb1: avoid -lgcc_s on darwin
Date: Wed, 30 Oct 2013 16:20:17 +0000
Message-ID: <1151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1151
X-GitHub-Login: kowey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confess I don't really understand the implications of this, but other packages seem to use the same fix, stating only that libgcc_s isn't available.  I'm just trying to make gnupg build! (it depends on libusb)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1151
base-commit: 383bb29d234d3466e0b5decc3d4f31d5a06645ae
