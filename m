From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ssh-agent: Limit the amount of time it keeps a key
Date: Thu, 13 Nov 2014 20:46:49 +0000
Message-ID: <4981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4981
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default: 1 hour

I think keeping keys indefinitely by default is a security risk.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4981
base-commit: 62dd6c1d72ccee8f662b311f67f080637a440380
