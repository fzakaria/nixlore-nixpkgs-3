From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] timelapse-deflicker: init at 142acd1
Date: Thu, 18 May 2017 23:05:33 +0000
Message-ID: <25904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25904
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a package for [timelapse-deflicker](https://github.com/cyberang3l/timelapse-deflicker).

Tested on macOS and NixOS.

The `ClassMethodMaker` Perl library is not a dependency of timelapse-deflicker but it's needed by `TermProgressBar`. But even though it's in its `propagatedBuildInputs`, I had an error running the program on how `ClassMethod` was not found, and adding `ClassMethodMaker` to the direct dependencies fixed it. Any idea what I'm doing wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25904
base-commit: 376fe51da2604d813421f5fb281517121389a2d1
