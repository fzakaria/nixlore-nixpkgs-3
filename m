From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: strip: File format not recognized
Date: Wed, 20 Apr 2016 05:21:59 +0000
Message-ID: <14842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14842
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building many programs, the `strip` command in `fixupPhase` emits the "File format not recognized" message many times. It would be nice if these messages were suppressed, as they do not mean anything.
### Steps to reproduce

See http://hydra.nixos.org/build/34720826 for an example (nix-build '<nixpkgs>' -A SDL_stretch); there are many others.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14842
