From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nsd: Fix automatic config options
Date: Thu, 19 Mar 2015 11:27:07 +0000
Message-ID: <6893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6893
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch the NSD (DNS server) module will automatically enable and disable nsd's compile time options as needed by the given service configuration.
This is how I always wanted it to be—I just did not know how to do this properly when I have created the module.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6893
base-commit: 80d8d1fc276cd6a075b28e89f75f141bc6770b7f
