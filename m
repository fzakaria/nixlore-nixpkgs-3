From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dropbox: 3.8.5 -> 3.6.9 [nixos-stable]
Date: Thu, 20 Aug 2015 18:29:29 +0000
Message-ID: <9373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9373
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dropbox as of 3.8.4 depends on qt 5.4, while nixos-14.12 is on qt 5.3
https://www.dropboxforum.com/hc/en-us/community/posts/204541685-Release-Candidate-3-8-4

This reverts commit f961f3d7939805270d3983769198f7f20834b884.
fixes #9338

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9373
base-commit: e6c54b5af2a38b5d4d261a9cc7cae0bdf150c613
