From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Ncftp manpage /usr/local workaround
Date: Sun, 22 Nov 2015 20:18:42 +0000
Message-ID: <11213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11213
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ncftp appears to not properly honor PREFIX in its manpage target and
tries to install them to /usr/local

Work around this by adding --mandir to its configure flags.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11213
base-commit: c89f058b4aeab7607936c5c9a2308dca74c0bd25
