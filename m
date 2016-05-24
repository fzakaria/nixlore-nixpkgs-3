From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME 3 window decoration theme broken
Date: Tue, 24 May 2016 09:17:26 +0000
Message-ID: <15661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15661
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using the default Adwaita theme, window decorations are not themed correctly (note the square corners and narrow window decoration)

![gnome-shell-theme](https://cloud.githubusercontent.com/assets/123539/15498122/7368212e-219e-11e6-995d-f3a3cc71c43f.png)

The colors of buttons in client-side window decorations are also off:

![nautilus](https://cloud.githubusercontent.com/assets/123539/15498686/e9bfb0f6-21a0-11e6-8231-e06dae9554b6.png)

While it should look like:

![screenshot from 2016-05-24 11-04-09](https://cloud.githubusercontent.com/assets/123539/15498691/ef79bc6c-21a0-11e6-96a2-fbdd2d3850de.png)
## Technical details
- System: 16.09.git.13f67b9 (Flounder)
- Nix version: nix-env (Nix) 1.11.2

where 13f67b9 is a private modification over cc41cb3 on something totally unrelated (unison downgrade).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15661
