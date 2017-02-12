From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix sessions with sddm.
Date: Sun, 12 Feb 2017 23:20:49 +0000
Message-ID: <22723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22723
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

From email:

> The sddm must be handled separately (as with kdm) in the xsession start
> script because it treats the Exec line in the .desktop file as a
> parameter and not a command, and due to the in the current master
> branch sddm cannot start a session.  The attached patch fixes this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22723
base-commit: 939c846ae7c2b330dbc317e4703926dbd554b030
