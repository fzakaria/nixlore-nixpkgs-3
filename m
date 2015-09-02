From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: journald not saving logs to disk
Date: Wed, 02 Sep 2015 18:30:44 +0000
Message-ID: <9614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9614
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing NixOS from http://hydra.nixos.org/build/25226407/download/1/nixos-graphical-15.09.24.4a63983-x86_64-linux.iso there was no /var/log/journal/.
As journald is by default guessing if it should write logs to disk based on that directories existance, all my logs were getting saved to /run/log/.

Shouldn't we use Storage=persistent by default?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9614
