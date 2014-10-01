From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Control for Sublime Text 2/3 Requires Symlink
Date: Wed, 01 Oct 2014 02:19:04 +0000
Message-ID: <4343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4343
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package Control, a package for installing more packages for Sublime Text 2 and 3 looks for the SSL certificates in a specific place `/etc/ssl/certs/ca-certificates.crt`, whereas in NixOS it's in `/etc/ssl/certs/ca-bundle.crt`. Since many users of Sublime Text 2 and 3 install Package Control, it'd be nice if a proper symlink was put in place when installing either of these packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4343
