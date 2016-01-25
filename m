From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sanoid: mostly usable, problems with syncoid
Date: Mon, 25 Jan 2016 15:59:36 +0000
Message-ID: <12609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12609
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sanoid is mostly usable right now.
Syncoid has problems with binary files location (expects specific
utilities like mbuffer and zfs to be present on the same location on
both local and remote hosts (what is problematic on NixOS) - 
however, it is usable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12609
base-commit: 495e8a6906950f73d7a0090b693c9af6dd0a658e
