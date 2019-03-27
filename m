From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] ghidra: improvements
Date: Wed, 27 Mar 2019 17:58:35 +0000
Message-ID: <58453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58453
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(wip: botched this  a bit)
changes so far:
- dont change the name of the ghidra launcher
- wrap more launchers with jdk

Questions:
- [ ] what should be done with the binaries in the server directory (I haven't looked at this yet)
- [ ] should all these binaries end up in bin?: are they all things that should end up in `$PATH` if someone uses Ghidra?

xref: #56959

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58453
base-commit: 8137fa520b33f2f7fd87ec9327d22cabf87f93cf
