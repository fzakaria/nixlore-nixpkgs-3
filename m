From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clarify dependency declaration in manual
Date: Wed, 11 Apr 2018 10:42:33 +0000
Message-ID: <38760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38760
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 12 different dependency types described in the manual with very long text.

In practice i see mostly _buildInputs_ and _nativeBuildInputs_ used, but right now (i'm a bit tired) i can't tell the difference from the description.

There are sentences like: "This means a -1 host and -1 target offset from the new derivation's platforms." Maybe i have to read the long preamble, but i only need a short reference right now.

I think there are buildtime dependencies and runtime dependencies. Why are 12 different typed needed with cryptic names like depsBuildBuild? Could this be more user friendly? Other distributions have only one type of dependencies.

Could we clean up that section to have less text, more on point descriptions and maybe a graphic, that shows the difference in one view.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38760
