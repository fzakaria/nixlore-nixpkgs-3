From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome3.gnome-session: update glib reference
Date: Wed, 03 Oct 2018 19:46:58 +0000
Message-ID: <47803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47803
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Found this one when working on gnome-3.30. Left over from https://github.com/NixOS/nixpkgs/pull/38486 where `gsettings` moved from glib's `dev` output to `bin`.

~Should be backported to 18.09.~

cc @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47803
base-commit: 67f58eee5ee8d21ccd914fbcde18e1be146dd490
