From: "orbitz" <orbitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add Riak 1.3.1
Date: Tue, 04 Jun 2013 02:13:41 +0000
Message-ID: <587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This modifies how the `riak` and `riak-admin` scripts work such that one has to specify environment variables for where the data, log, and etc directories live.

This should be reviewed to make sure these are the kind of changes to how one operates Riak that we want.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587
base-commit: 8d167adaf43ae850a0473035c6bffea67dabc9c1
