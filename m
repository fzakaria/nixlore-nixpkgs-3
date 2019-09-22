From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paperwork: missing .desktop
Date: Sun, 22 Sep 2019 20:25:33 +0000
Message-ID: <69263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69263
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paperwork currently has no .desktop file.

See https://gitlab.gnome.org/World/OpenPaperwork/paperwork/issues/854 for upstream issue to make the .desktop part of the repository.

We'd need to either copy it (for next release), include it written ourselves (see https://gitlab.gnome.org/World/OpenPaperwork/paperwork/blob/develop/paperwork-gtk/src/paperwork/frontend/shell.py#L103 for the upstream one), or maybe somehow run `paperwork-shell install` during installation? (not sure this last one would work)

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69263
