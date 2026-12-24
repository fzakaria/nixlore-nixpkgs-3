From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] filestash: init at 0.6.0-unstable-2026-12-17
Date: Thu, 24 Dec 2026 12:54:52 +0000
Message-ID: <606902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606902
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224125452.7uorXWH4QMGapmSxqWN3r6TBquTZ0tLZ8GM_fsz8_cc@z>

Adds [Filestash](https://github.com/mickael-kerjean/filestash), a web file manager supporting many storage backends.

Upstream has no newer release tag than v0.4, so this packages the current upstream revision (`0.6.0-unstable-2026-12-17`). The build uses the pure-Go image plugin and fetches the xterm.js assets used by the console plugins as fixed-output derivations.

## Things done

- [x] Built on `x86_64-linux`.

AI assistance: the derivation was drafted with `pi`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606902
base-commit: fd174b72b83995b48278c012946dc9cf85ff2211
