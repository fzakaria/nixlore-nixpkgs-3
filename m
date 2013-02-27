From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: recent problems with nvidia-settings
Date: Wed, 27 Feb 2013 09:33:35 +0000
Message-ID: <339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioned in #314. Using nvidia-settings to enable external monitor makes X crash. Logs seem to show nothing useful: journalclt shows just _X server for display :0 terminated unexpectedly_, Xorg.0.log here https://gist.github.com/vcunat/5046619.

Reproducibility: 2 crashes / 2 attempts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339
