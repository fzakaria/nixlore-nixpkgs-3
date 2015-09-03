From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stevedore: add pbr to propagatedBuildInputs
Date: Thu, 03 Sep 2015 06:30:12 +0000
Message-ID: <9630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9630
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a crash in flexget and possibly other packages. I think the
issue was introduced in fc1165b0d94ec8b1b01b7522ed3143bd3dd03e5c

Without this patch, flexget gives an error at start about not being able to locate pbr.  This fixes it on my system.  I don't know enough about these packages or Python to be completely sure whether this is the correct fix.

cc @domenkozar @jagajaga @mbakke

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9630
base-commit: 4bd817b82aaf4a46eba9f2d842aa102b57f03c70
