From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [backport] Miniupnpd and bittorrent improvements (#46443)
Date: Sat, 06 Oct 2018 04:40:29 +0000
Message-ID: <47956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47956
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #46443

That PR fixes a test and adds another test.

[18.09/backport-46443 9dc6bdcc09a] miniupnpd: wrap iptables scripts to use correct PATH
 Date: Sat Sep 15 15:07:27 2018 +0200
 1 file changed, 14 insertions(+), 2 deletions(-)
[18.09/backport-46443 4342bdd79d2] nixos: miniupnpd: use iptables scripts
 Date: Sat Sep 15 15:08:18 2018 +0200
 1 file changed, 2 insertions(+), 22 deletions(-)
[18.09/backport-46443 3ab4c763825] tests: upnp: init test for upnp using miniupnpd / miniupnpc
 Date: Sat Sep 15 15:09:05 2018 +0200
 2 files changed, 95 insertions(+)
 create mode 100644 nixos/tests/upnp.nix
[18.09/backport-46443 b4532120054] tests: bittorrent: improve stability
 Date: Sat Sep 15 15:15:32 2018 +0200
 1 file changed, 66 insertions(+), 33 deletions(-)
[18.09/backport-46443 fc8769dbfcd] tests: bittorrent: add bobvanderlinden as maintainer
 Date: Sat Sep 15 15:15:50 2018 +0200
 1 file changed, 1 insertion(+), 1 deletion(-)

This PR is mainly to satisfy the requirements of testing via CI before merging.

cc @bobvanderlinden 

@GrahamcOfBorg test upnp bittorrent

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47956
base-commit: 6a3f5bcb061e1822f50e299f5616a0731636e4e7
