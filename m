From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set operations on meta.platforms
Date: Tue, 18 Dec 2018 05:49:56 +0000
Message-ID: <52463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52463
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to define `meta.platforms` using set operations? For example, mongodb should no longer be built on 32-bit platforms. Currently, `platforms = platforms.unix`. How can I effectively set  `platforms = platforms.unix - platforms.i686`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52463
