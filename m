From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glib: fix libgio segfaults
Date: Wed, 09 Jan 2019 22:06:45 +0000
Message-ID: <53714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53714
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular this fixes the libmediaart tests.

closes #53701

Built `libmediaart` successfully on x86_linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53714
base-commit: d9753c6e52069e6210e900f0a17a370e42d7dbc5
