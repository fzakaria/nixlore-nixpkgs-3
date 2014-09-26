From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vlc: Add ffmpeg version 2.3.x for vlc.
Date: Fri, 26 Sep 2014 23:45:45 +0000
Message-ID: <4286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4286
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d6821cc9a83f00834f2003d3c6e15597c24421a7 broke vlc. Vlc doesn't support libavcodec >= 56 yet (fails with a configuration error) so it needs an older version of ffpmeg. This patch adds back the 2.3.3 version of ffmpeg so vlc can build against it.

ffmpeg maintainer: @Fuuzetsu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4286
base-commit: d346a9cc079f5d0441795504ccfd87db1fc2d89a
