From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove which -> type -P bash alias.
Date: Thu, 03 Mar 2016 17:00:32 +0000
Message-ID: <13649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13649
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliases are not the same as programs. They won't work in subshells.
It's better to just use `which` binary as it's only 88K.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13649
base-commit: 7a360b13a0ac35c0f6109d251880ae698c13b221
