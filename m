From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Wed, 19 Nov 2014 17:00:34 +0000
Message-ID: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know if expected or unexpected, but doing a `nixos-rebuild boot`, then reboot but the `/run/opengl-driver` is still the old one. Had to do `nixos-rebuild switch` to fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5051
