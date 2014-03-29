From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cjdns: bump
Date: Sat, 29 Mar 2014 19:13:12 +0000
Message-ID: <2066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2066
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build system is now nodejs based
new nixos module to start cjdns

The configuration is loaded from /etc and must be generated manually by the user.
This is because cjdns loads the config from stdin, and the config contains a private key and passwords, and contains values that are generated at random. It's a mess.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2066
base-commit: 22c04a2fe121edfdc7950fea293c0ed2eea769e7
