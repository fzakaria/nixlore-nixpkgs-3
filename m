From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lttng-modules: 2.6.2-1-g7a88f8b -> 2.6.3
Date: Mon, 14 Sep 2015 19:32:42 +0000
Message-ID: <9861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9861
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also drops the assertion about kernel.version - we don't have
anything older than 3.4 in nixpkgs anyway.

This is a cherry-pick from https://github.com/NixOS/nixpkgs/pull/9816

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9861
base-commit: bc6c6f144461bb3ce020040db5fcefe6484c0502
