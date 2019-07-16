From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra can't evaluate nixos:trunk-combined
Date: Tue, 16 Jul 2019 17:43:32 +0000
Message-ID: <64929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64929
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hydra-eval-jobs returned signal 134:

which means out-of-memory killer, most likely (I think).  The ratio of successes has been rather bad several days ago already, but now we seem to be completely stuck (many attempts without any success).

Among other issues, it blocks security updates from getting to the nixos-unstable channel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64929
