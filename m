From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] macchanger: new expression
Date: Sat, 22 Nov 2014 07:24:41 +0000
Message-ID: <5081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5081
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having perused the source, I'm pretty sure this is linux only.
Tested randomisation and resetting to factory default.
Obviusly, macchanger must be run before dhcpcd et al.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5081
base-commit: 444bda19362e6b3d725b91dbcd2f2963f3fc23e8
