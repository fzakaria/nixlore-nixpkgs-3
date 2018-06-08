From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow changing console-mode setting in systemd-boot
Date: Fri, 08 Jun 2018 16:25:21 +0000
Message-ID: <41714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41714
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
systemd-boot has a `console-mode` setting (see [this page](https://www.freedesktop.org/software/systemd/man/loader.conf.html)) but there is no NixOS configuration option available that allows this to be set.

### Steps to reproduce
Use systemd-boot with NixOS, attempt to change `console-mode` setting, be unable to change `console-mode` setting.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41714
