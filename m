From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flpsed: ghostscript patch, fixes, new url
Date: Thu, 23 Feb 2017 14:17:15 +0000
Message-ID: <23106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23106
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gs was called at runtime, fix the execvp call.
The url changed to its own domain.
A little face-lift for the package code.

The program still does not work really well for me, but at least a little better now.

@Fuuzetsu, does the menu work for you in this version?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23106
base-commit: 11d86725df24e6b05e8a9b2bdbcff92b09570ac7
