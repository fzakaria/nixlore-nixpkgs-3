From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add platform definition for BeagleBone and default to it on armv7l-linux.
Date: Sat, 31 Jan 2015 13:12:25 +0000
Message-ID: <6077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6077
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be sufficient to use nix on ARMv7 (e.g. BeagleBone), but of course not NixOS.
Note: not completely tested due to other issues, but at least we now pass the right floating-point options to the gcc configure script. Without this, I had an error since gcc doesn't figure it out by itself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6077
base-commit: 87377cec15d1fe8ee1aa129b051d69b180e2d332
