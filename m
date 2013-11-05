From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu: Update to 1.6.1
Date: Tue, 05 Nov 2013 14:03:52 +0000
Message-ID: <1175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1175
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qemu 1.5.2 no longer works for me. I get "Device or resource busy" when I try to create a qemu machine with libvirt (on Linux 3.11). qemu 1.6.1 works fine, though.

However, there was some problem last time I tried updating to 1.6.0. A lot of Hydra builds failed. @edolstra How can I verify that 1.6.1 isn't broken in the same way?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1175
base-commit: 144a833cd0dee4e3a5928e19135c870aedea45bb
