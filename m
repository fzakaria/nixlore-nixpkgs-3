From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Portaudio doesn't install pkgconfig file on Darwin
Date: Sat, 09 Jan 2016 14:02:26 +0000
Message-ID: <12264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12264
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current default.nix doesn't perform the `make install` in `installPhase`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12264
