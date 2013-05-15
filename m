From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix empty cleanupCmds in myEnvFun.
Date: Wed, 15 May 2013 14:34:50 +0000
Message-ID: <536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

foo() { } error's in bash. This patch adds a single 'true' to the
function to make sure it's always valid & succeeds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/536
base-commit: 7bbe5823e89bc903dce685aab489335585d28d0b
