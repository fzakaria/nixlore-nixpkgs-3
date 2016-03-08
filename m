From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modules/users-groups: add shell example
Date: Tue, 08 Mar 2016 17:04:44 +0000
Message-ID: <13765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13765
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #9872

Cannot use the example attribute, because using $ results in:
Example: "\${pkgs.bash}/bin/bash"
Not sure if it’s an escaping bug in the docbook tranformation.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13765
base-commit: 1e2d8bdb790e4acfe74b264ac959241538f34f10
