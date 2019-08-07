From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename several GNOME3 options
Date: Wed, 07 Aug 2019 23:14:10 +0000
Message-ID: <66302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66302
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently these options, after reflection, are named confusingly because they're aren't useful as a standalone "service" and are better recognized as programs/applications.

* `services.gnome3.file-roller.enable` -> `programs.file-roller.enable`
* `services.gpaste.enable` -> `programs.gpaste.enable`
* `services.evince.enable` -> `programs.evince.enable`
* `services.gnome3.gnome-disks.enable` -> `programs.gnome-disks.enable`
* `services.gnome3.gnome-documents` -> `programs.gnome-documents`

Not sure if `services.gnome3.sushi` should be a `programs`.

---

Do you think it's worth it to rename these like this?
It's already confusing that you have to use a NixOS module
to use certain packages. Could we devise something better here?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66302
