From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma tests are broken
Date: Thu, 23 Mar 2017 07:45:13 +0000
Message-ID: <24240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24240
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Last success on March 11, but we have about a week without evaluation after that http://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.plasma5.x86_64-linux (i686 looks the same)
- Example log: http://hydra.nixos.org/build/50047287/nixlog/20/raw (newer ones look the same locally but Hydra doesn't show logs anymore for some reason)
- Note that latest nixos-unstable is ~17 days old ATM.  All other tests seem fine now (or were during the last 24h).

/cc @ttuegel, just in case.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24240
