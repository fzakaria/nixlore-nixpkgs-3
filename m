From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lash: Add propagated build input
Date: Thu, 22 Oct 2015 19:17:00 +0000
Message-ID: <10549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10549
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for jackmix to build successfully against jack2 (which doesn't use libuuid), the libuuid used by lash needs to be propagated build input.

Tested locally on x86_64.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10549
base-commit: 2b71fdbbc36e560b73da5a6a6c10505f82decc80
