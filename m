From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add NixOS option for /etc/fuse.conf entries
Date: Sun, 29 Oct 2017 11:11:33 +0000
Message-ID: <30923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30923
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now ipfs module puts in a `user_allow_other` into /etc/fuse.conf. However if other modules also make use of fuse, how would these settings be resolved? Should there be an option for fuse settings, that all modules make use of, and can alert errors if there are conflicting entries?

We need to have a centralised option for configuring the `/etc/fuse.conf` usable by all services like IPFS or SSHFS or S3FS... etc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30923
