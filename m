From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos containers with more security constraints
Date: Fri, 11 Sep 2015 18:25:24 +0000
Message-ID: <9804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9804
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd-nspawn already supports user namespaces, network namespaces, capability dropping. Also assigning an apparmor profile should proabably be possible. This could eventually make nixos containers usable in production. This also probably neeeds systemd upgrade.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9804
