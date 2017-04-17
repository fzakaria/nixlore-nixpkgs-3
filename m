From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS image generation tests
Date: Mon, 17 Apr 2017 20:09:02 +0000
Message-ID: <24973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24973
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have no VM tests that directly test our image generation scripts, and probably should. Things like nixos/tests/ec2.nix test it indirectly but most other tests share the store with the host.

A lot of the image testing machinery could probably be shared with the installer tests, too, since the checks we want to run after running the installer are probably the same as the tests we want to run after booting an image.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24973
