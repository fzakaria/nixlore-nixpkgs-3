From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package libibverbs pulls from deprecated repository
Date: Tue, 26 Dec 2017 21:42:36 +0000
Message-ID: <33090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33090
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The [libibverbs](https://github.com/NixOS/nixpkgs/blob/af7e47921c481c3b1677e6b25755760a8ff9c411/pkgs/development/libraries/libibverbs/default.nix#L29) package pulls it's sources from a [repository](http://downloads.openfabrics.org/verbs/)  that is marked as deprecated. The new recommended location for this package is http://github.com/linux-rdma/rdma-core.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33090
