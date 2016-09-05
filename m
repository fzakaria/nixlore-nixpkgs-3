From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos-rebuild_doesn=E2=80=99t_show_package_list_on_nix_rebuild?=
Date: Mon, 05 Sep 2016 12:51:40 +0000
Message-ID: <18318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18318
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When nix needs to be rebuilt on rebuild, the list of packages to be fetched is only shown once, for the packages nix needs for itself. The long list of packages for the system is not shown if nix is built for.
It is shown if nix doesn’t need to be built.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18318
