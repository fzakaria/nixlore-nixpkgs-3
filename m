From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add libbitcoin packages
Date: Thu, 15 Sep 2016 21:45:21 +0000
Message-ID: <18644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18644
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libbitcoin org: https://github.com/libbitcoin/

Looks like there was one attempt to get this started, #964, that was abandoned.

I've gotten libbitcoin, libbitcoin-client, and libbitcoin-explorer working [in my local config](https://github.com/chris-martin/home/tree/d4d767a1e632c3729e6cd97a077ed6121a2bc3e1/nix/pkgs/libbitcoin).

libbitcoin-explorer provides the `bx` executable, a command-line utility for working with bitcoin.

libbitcoin-client depends on czmqpp (#18643). It looks like the czmqpp dependency has been [removed](https://github.com/libbitcoin/libbitcoin-client/commit/48a87472f015024391f486e87183ea3673181bdf#diff-67e997bcfdac55191033d57a16d1408a) from libbitcoin-client master, but a release has not been made since then.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18644
