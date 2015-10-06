From: "aespinosa" <aespinosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] screen: fix utmp.c compile problem in darwin
Date: Tue, 06 Oct 2015 13:49:11 +0000
Message-ID: <10254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10254
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the patch specified in http://savannah.gnu.org/bugs/?45359

Tested on my OSX 10.9.5 machine.

cc @geerds @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10254
base-commit: 0915f161674a557a1625d9c252c76748c837eb7d
