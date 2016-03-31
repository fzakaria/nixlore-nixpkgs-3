From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] simplify ISSUE_TEMPLATE
Date: Thu, 31 Mar 2016 14:20:43 +0000
Message-ID: <14342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14342
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes a few things that I feel don't really make sense for most of the reported issues:
- Expected & actual result. Usually this ends up as `X should work` / `X doesn't work`.
- Kernel version. Rarely matters.

Also moved the description to the top, because that's what you want to read first, right?

Discuss!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14342
base-commit: fc1e886f1b97d5eebd267a6bf7af2205a889b381
