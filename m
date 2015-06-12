From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gparted and gmpc conflict on 'share/icons/hicolor/icon-theme.cache'
Date: Fri, 12 Jun 2015 09:34:16 +0000
Message-ID: <8305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8305
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gparted and gmpc both add the 'share/icons/hicolor/icon-theme.cache' file. I think we should remove these cache files.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8305
