From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add Babel (JavaScript transpiler) packages to nodePackages
Date: Wed, 14 Sep 2016 07:09:21 +0000
Message-ID: <18578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18578
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These patches add to `nodePackages` many packages from NPM for the
JavaScript "transpiler" Babel, specifically —
- `babel-cli`,
- `babel-eslint`,
- `babel-polyfill`,
- Babel's "presets", and
- Babel's many "transforms".

Additionally, the regeneration of the generated `nodePackages` files
resulted in the `pbkdf2` package being updated.

I have tested the added Babel packages per nixpkgs manual section 10.1
("Making patches"), on a NixOS system on the `nixos-unstable` channel
with build sandboxing enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18578
base-commit: ee4c4768a43bc0761996405f30e6890b98212a0f
