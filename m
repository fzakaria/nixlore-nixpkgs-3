From: "cschomburg" <cschomburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deluge: incompatible with libtorrent-rasterbar 1.1
Date: Mon, 22 Aug 2016 21:26:57 +0000
Message-ID: <17924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17924
X-GitHub-Login: cschomburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Deluge 1.3.12 is incompatible with current libtorrent-rasterbar 1.1 introduced in 0236661. There are a few exceptions thrown in the log and several core features do not work as expected, e.g. seeding torrents get queued, although queues are disabled. The Deluge team does not plan to fix this, but it looks like libtorrent might in version 1.1.1.

References:
http://forum.deluge-torrent.org/viewtopic.php?t=53939
http://forum.deluge-torrent.org/viewtopic.php?f=7&t=54059
https://bugs.archlinux.org/task/49861
## Technical details
- System: 16.09pre87431.3badad8
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre87431.3badad8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17924
