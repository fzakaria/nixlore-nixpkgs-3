From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Upgrade Systemd to v209
Date: Thu, 20 Feb 2014 10:10:35 +0000
Message-ID: <1795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1795
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pretty major change which brings dbus and systemd up to the most recent versions. I'm still working on this patch but I'd like to put it out there to make progress. Nixos still does not build even though systemd should.

One of the benefits to upgrading is that it would greatly reduce the complexity in our networking services as this version of systemd brings the networkd component.

Note: This looks to be broken on arm as per the release notes.
http://lists.freedesktop.org/archives/systemd-devel/2014-February/017146.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1795
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
