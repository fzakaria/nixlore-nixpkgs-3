From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document printing
Date: Mon, 10 Dec 2018 10:34:53 +0000
Message-ID: <51823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51823
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

>How do i print on NixOS?

probably just `services.printing.enable = true;`

Then configure printer with settings of your DE. Maybe example with KDE/GNOME/Xfce?

>What other settings i might need?

### Steps to reproduce

This topic came up in https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-445766966

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51823
