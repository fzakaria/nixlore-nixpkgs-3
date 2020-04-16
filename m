From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME test is nondeterministic
Date: Thu, 16 Apr 2020 14:27:07 +0000
Message-ID: <85376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85376
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flakiness is "well-known" by now, see e.g. https://github.com/NixOS/nixpkgs/pull/85185#issuecomment-613148909, https://github.com/NixOS/nixpkgs/pull/85223#issuecomment-614291790; there's systemd unit dependency issues in the test.

@yegortimoshenko has a patch that improves this, not sure if it fixes it entirely.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85376
