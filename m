From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ssh module: disable agent by default
Date: Thu, 15 Jun 2017 17:37:57 +0000
Message-ID: <26605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26605
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This should be a rather uncontroversial change but some feedback would be appreciated

IMHO launching a ssh-agent is not needed for every user session. It might make sense on desktop systems but not on servers or in containers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26605
base-commit: 2a24fdaee091903a1cd2dcc15872d0be1ee153b6
