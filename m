From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hs-mesos: fix build
Date: Sun, 15 Mar 2015 23:00:45 +0000
Message-ID: <6824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6824
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mesos was propagating the wrong protobuf version, and the cabal file
referenced some impure paths.

/cc @iand675 @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6824
base-commit: 79f368928908e8f6bd28ab1e94ae5fe45b762586
