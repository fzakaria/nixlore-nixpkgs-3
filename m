From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Icoutils shouldn't be linux-specific
Date: Fri, 24 Mar 2017 11:22:52 +0000
Message-ID: <24282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24282
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icoutils is marked as `platform: linux`, so it refuses to install on darwin.

I guess it should be `platform: unix`; it claims to support any POSIX system?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24282
