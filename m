From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chroot environments have no `/usr/bin/env`?
Date: Sun, 08 Feb 2015 12:50:31 +0000
Message-ID: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be a stupid question, but I just realized that Nix chroot environments (as configured by NixOS) have no `/usr/bin/env` path. This comes as a surprise to me. Has this always been this way? How are scripts supposed to specify a portable shebang to, say `bash`, without having a reliable path to `env`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6227
