From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cnijfilter2: 5.30 -> 5.70
Date: Tue, 26 Mar 2019 19:41:20 +0000
Message-ID: <58399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58399
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newly supported series in version 5.40:

MB2100, MB2700, iB4100, MB5100, MB5400, TS9000, TS8000, TS6000, TS5000, MG3000, E470, G4000

Newly supported series in version 5.50:

E200, E300, E3100, TR7500, TR7530, TR8500, TR8530, TR8580, TS200, TS300, TS3100, TS5100, TS6100, TS6130, TS6180, TS8100, TS8180, TS9100, TS9180, TS8130, XK70, XK50

Newly supported series in version 5.60:

G3010, G4010

Newly supported series in version 5.70:

TS8200, XK80, TS8230, TS8280, TS6200, TS6230, TS6280, TS9500, TR9530, TS9580, TR4500, E4200

---

#### Note that I have only successfully built this but I'm not able test it because I personally don't have a Canon printer. I've done this bump mainly for someone else who owns a newer printer which is only supported in version 5.70.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58399
base-commit: 018d329dbc1e3c710305a279aabab5bcde5fcde8
