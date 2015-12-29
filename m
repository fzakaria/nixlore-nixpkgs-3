From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sublime Text tries to use /bin/bash when executing commands for build systems
Date: Tue, 29 Dec 2015 01:13:03 +0000
Message-ID: <12011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12011
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See line 66 of `exec.py` in `/nix/store/*-sublimetext3-3083-bin/Packages/Default.sublime-package`

I assume this applies to any shell command, not just those for build systems, but building is where it's particularly noticeable.

`Default.sublime-package` is a zip file, so it will need to be unpacked, patched and repacked.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12011
