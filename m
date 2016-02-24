From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo searches specific system directories for SSL certs
Date: Wed, 24 Feb 2016 06:31:14 +0000
Message-ID: <13414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13414
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/sfackler/rust-openssl/blob/3ca5ecac7427cd37947352552cc517c7db8fd4fd/openssl-sys/src/probe.rs#L14

This should be patched out (or env var support patched in), but I'm not familiar enough with the rust builders to figure out where to start.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13414
