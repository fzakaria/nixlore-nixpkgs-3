From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg 3 by default
Date: Fri, 01 Jul 2016 01:02:45 +0000
Message-ID: <16632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16632
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switches over to ffmpeg 3 by default.

The reverse dependencies have been tested here: https://headcounter.org/hydra/jobset/profpatsch/ffmpeg_3-test
and rolled back to manual ffmpeg 2 overrides where still necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16632
base-commit: 14a42dba66bb6258e13724b8b3ebddffff2a4a2f
