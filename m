From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSChrootEnv requires root, possibly unnecessarily
Date: Tue, 08 Dec 2015 21:51:25 +0000
Message-ID: <11559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11559
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like we could have `buildFHSChrootEnv` work without root by using user namespaces.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11559
