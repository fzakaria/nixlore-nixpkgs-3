From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BashOnWindows needs patch for lndir
Date: Mon, 31 Jul 2017 19:03:56 +0000
Message-ID: <27808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27808
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @pikajude found in https://github.com/Microsoft/BashOnWindows/issues/2229, BashOnWindows will need a patch for xorg's `lndir` in order for `symlinkJoin` to work there. As noted in that issue, a strong argument can be made that this is a bug in `lndir`. I think we (by which I probably mean "I", if I can find the time soon) should send a patch upstream for the sake of our Windows users, so I'm tracking that objective here in this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27808
