From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opendkim is broken in master
Date: Mon, 04 Jun 2018 19:13:38 +0000
Message-ID: <41460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41460
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After 480434f7eeefed7026dbbd11a4a0b1e4bfc1f137, `opendkim` no longer compiles in `master`.

### Steps to reproduce

    $ nix-build ~/src/nixpkgs --no-out-link -A opendkim

Ping @matthewbauer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41460
