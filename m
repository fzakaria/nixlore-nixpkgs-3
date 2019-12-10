From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mate DE shutdown: at-spi-bus-launcher not responding
Date: Tue, 10 Dec 2019 17:09:05 +0000
Message-ID: <75447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75447
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When the computer is asked to shutdown via the Mate desktop environment system menu, a dialog window tells that `at-spi-bus-launcher` is still running and not responding.

Testing on a VM:

![mate3](https://user-images.githubusercontent.com/1217934/70551424-44956400-1b56-11ea-825d-bb1cc95dcc50.png)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.1, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre204199.3140fa89c51"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75447
