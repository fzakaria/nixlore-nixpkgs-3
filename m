From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_fwupd:_1.2.10_=E2=86=92_1.3.3?=
Date: Mon, 18 Nov 2019 18:04:48 +0000
Message-ID: <73700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73700
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fwupd/fwupd/blob/1.3.2/data/org.freedesktop.fwupd.metainfo.xml#L35-L90

- systemd.tmpfiles should not be necessary, as the systemd service switched to StateDirectory.

----

- [x] built on NixOS with sandboxing
- [x] ran the installed tests
- [x] Run `fwupdmgr get-devices` in the VM and checked there are no errors in the journal.

Closes: https://github.com/NixOS/nixpkgs/issues/71140

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73700
base-commit: a6934e36534f8a87a78f877eee65c08fa9867ba5
