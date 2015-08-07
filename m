From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wrap sbt with $JAVA_HOME
Date: Fri, 07 Aug 2015 01:15:07 +0000
Message-ID: <9148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9148
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sbt needs to know JAVA_HOME for some applications (e.g. executing `ensime-gen` as in https://github.com/ensime/ensime-emacs/wiki/Quick-Start-Guide).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9148
base-commit: 6542c344bcf0077e7530a0e8f02034aa92b52b39
