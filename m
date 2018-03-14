From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Wed, 14 Mar 2018 11:04:54 +0000
Message-ID: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Our SELinux 2.4 is >3 yrs old and produces some build fails with gcc7.
[WIP] since this update involves multiple packages which will be added here incrementally.

/cc @phreedom @andir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36978
base-commit: cb6f88ce5ea98998701e1d49690e294ab2613daa
