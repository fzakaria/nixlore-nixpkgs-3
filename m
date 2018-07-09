From: "jlelse" <jlelse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is it possible to add / mount writable directory to package?
Date: Mon, 09 Jul 2018 12:23:38 +0000
Message-ID: <43251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43251
X-GitHub-Login: jlelse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Because it isn't possible to get VirtualBox extension packages working when using the unstable channel I thought about adding a writable directory to the VirtualBox package. When trying to manually install the extension pack (via settings) it tries to write to a relative path in the nix-store, but that fails because it is read-only. Is something like this possible? Or is there any fix for building VirtualBox  and Extension Pack from the unstable channel? I really want to switch to NixOS as primary distro, but VirtualBox and the Extension Pack, which is needed for USB 3.0 are holding me back (I need to run Windows for a few things).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43251
