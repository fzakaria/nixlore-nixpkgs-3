From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Plasma 5.2 preview
Date: Wed, 28 Jan 2015 15:08:19 +0000
Message-ID: <6029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6029
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a preview of Plasma 5.2 and KDE Frameworks 5.6. They are not set as the default, but you can build a Plasma 5.2 desktop by overriding `plasma5_stable = plasma5_latest` and `kf5_stable = kf5_latest`.

The major runtime bugs have been patched, so this is suitable for testing, but probably not for daily use.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6029
base-commit: c0eff1de61dcacaa7023e9800f8e3a8a2c76231a
