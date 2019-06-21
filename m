From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/bluetooth: don't install obex tools by default
Date: Fri, 21 Jun 2019 09:26:28 +0000
Message-ID: <63607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63607
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently setting `hardware.bluetooth.enable = true` install the OpenOBEX tools along with bluez.
Since sharing files over bluetooth seems pretty uncommon and the packages are more than 200MB I propose we don't install them by default.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63607
base-commit: f9ef45b183356aad76e466eafbbff162615a148d
