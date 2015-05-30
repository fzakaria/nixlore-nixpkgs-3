From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] grsecurity: configure via sysctl
Date: Sat, 30 May 2015 23:30:27 +0000
Message-ID: <8080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8080
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice, this is what I think the grsecurity module should be doing. This is based on my own setup, which suits my own needs very well and lines up with what Arch Linux does. See the commit message for details. The existing, commented out options belong in a builder expression or something, I think ...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8080
base-commit: 26fa60ac55a3a44a2af7792b455a0535164b2079
