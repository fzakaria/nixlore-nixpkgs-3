From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Support boot from USB disks with "uas" Linux module
Date: Thu, 09 Mar 2017 13:15:32 +0000
Message-ID: <23665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23665
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This allows booting from disks attached over USB 3, such as SATA/mSATA USB docks/enclosures.

###### Things done

Tested boot from iso_minimal on a USB disk that did not boot before.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23665
base-commit: 15a1743d87edf9f2c85ded977ced7dba52ad6beb
