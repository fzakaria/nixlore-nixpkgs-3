From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnat does not compile
Date: Fri, 12 Dec 2014 09:57:26 +0000
Message-ID: <5307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5307
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being gnat part of the gcc collection, I think it's important to have it in 14.12. Build failure here: http://hydra.nixos.org/build/16945069

Checking the config.log I see: `cc1: error: unrecognized command line option "-Wno-builtin-macro-redefined"`

I believe that this gnat version requires a more recent gcc for bootstrap, cc @edolstra @iElectric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5307
