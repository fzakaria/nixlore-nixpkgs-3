From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] small vsftpd improvements
Date: Fri, 11 Oct 2013 02:30:19 +0000
Message-ID: <1060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1060
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add userlist and userlistFile options
- make docummentation strings more understandable.
- Use environment.etc."vsftpd".text because I can't think about any
  reason why a shell script should be used. That code was written in 2009.

This is: https://github.com/NixOS/nixos/pull/272

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1060
base-commit: c51e6c75a6b43e99e00d308986dfc1acfebe7aec
