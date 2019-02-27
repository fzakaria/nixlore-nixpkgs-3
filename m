From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLVM 8 (currently on -rc3)
Date: Wed, 27 Feb 2019 21:53:53 +0000
Message-ID: <56490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56490
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It would be good to get started on this so as to provide feedback upstream and so we're ready when the release is made.

I'm not sure if this release will build in the same way as the previous versions, or if it's time to use `runtimes` and similar directories as upstream increasingly prefers (and possibly single unified tree).

Unfortunately I don't think I'll have time to tackle this in the near-ish future, so flagging it in case someone else wants to take on this task :).

As usual LLVM and NixOS releases are close but not quite close enough to easily include the LLVM release in 19.03 (but new versions can be backported so not a big deal perhaps).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56490
