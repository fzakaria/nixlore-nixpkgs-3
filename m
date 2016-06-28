From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd-logind: reload when logind.conf changed
Date: Tue, 28 Jun 2016 07:08:07 +0000
Message-ID: <16568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16568
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Reload systemctl-logind.service when /etc/systemd/logind.conf has been updated.
###### Things done
- Built on platform(s)
  - [X] NixOS
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

That's all folks !

This was noticed because #16021 did not reload the service.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16568
base-commit: def310df459f649a4ce2df8b7ba19aa8e4d5af58
