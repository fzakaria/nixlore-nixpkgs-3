From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add the mach_init_routine symbol to our libSystem
Date: Fri, 21 Oct 2016 20:27:28 +0000
Message-ID: <19758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19758
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently breaks `iperf`, but will probably cause trouble for other builds that use debug flags.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19758
