From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install: don't check that /mnt is a mount point
Date: Tue, 09 Feb 2016 23:19:14 +0000
Message-ID: <12908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12908
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This check is not really needed for some configurations, for example, I built a NixOS root tree with this patch and deployed it to an OpenVZ container.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12908
base-commit: 4dacb1116a34962e3a767059551ba1af77723d75
