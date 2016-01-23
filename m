From: "tvestelind" <tvestelind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] vassal: new package
Date: Sat, 23 Jan 2016 01:48:53 +0000
Message-ID: <12562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12562
X-GitHub-Login: tvestelind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created a new package for VASSAL, an open-source boardgame engine.

I have tested it manually by building, launching and playing around a bit. I loaded one game module and it worked.

One thing that I noticed that didn't work was the help, but I think it's because VASSAL cannot find a browser, because I have made sure that the path to the help file is correct.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12562
base-commit: 2e62f785d49f0dc386b3b93ceb20965ee9ce39cd
