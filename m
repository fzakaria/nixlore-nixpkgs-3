From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add ori, a secure distributed filesystem.
Date: Wed, 14 May 2014 18:06:15 +0000
Message-ID: <2645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2645
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ori is a distributed file system built for offline operation and empowers the user with control over synchronization operations and conflict resolution. We provide history through light weight snapshots and allow users to verify the history has not been tampered with. Through the use of replication instances can be resilient and recover damaged data from other nodes.

http://ori.scs.stanford.edu/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2645
base-commit: 3c656b702c77d8d7c54f0459ceb89ecc16633f9d
