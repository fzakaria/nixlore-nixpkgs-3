From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgbackup closure depends on tox, detox, eventlet and more
Date: Sun, 12 Jun 2016 12:58:48 +0000
Message-ID: <16171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16171
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

when adding borgbackup to my system packges,
to my surprise without actually compiling it sill depended on tox, detox eventlet and maybe more

i am also surprised that tests for nix package installs use tox, since that usage is misplaced

nix should run tests directly against the installed version

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16171
