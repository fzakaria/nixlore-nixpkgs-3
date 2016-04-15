From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Transient test failures
Date: Fri, 15 Apr 2016 17:26:22 +0000
Message-ID: <14733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14733
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(If there's already an issue to discuss this issue, please reference it and close this one)

http://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents often has failures (red crosses) that are fixed simply by relaunching the tests (only those with certain rights on hydra can do this).

I'm opening this issue so that we can document, discuss and hopefully fix these transient failures.

As an example, we can look at `nixos:trunk-combined:nixos.tests.networking.scripted.dhcpSimple.x86_64-linux` to get the discussion going:

http://hydra.nixos.org/build/34509732/log ⇐ succeeded
http://hydra.nixos.org/build/34566924/log ⇐ failed

cc @edolstra @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14733
