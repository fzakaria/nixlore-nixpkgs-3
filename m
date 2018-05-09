From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] feh: remove --theme=feh parameter
Date: Wed, 09 May 2018 03:22:17 +0000
Message-ID: <40201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40201
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whatever this is, it keeps adding --theme=feh to my ~/.fehbg every time I call it.
Is this wrapper even needed at all? I can call `./.feh-wrapped` manually on my system without issues.

EDIT: ![Screenshot](https://i.imgur.com/ZMYIThL.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40201
base-commit: fba7c3adf879d8dffa302c67e133ad67a148301c
