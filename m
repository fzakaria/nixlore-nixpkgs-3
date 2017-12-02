From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Core fonts disappeared from nixos-unstable
Date: Sat, 02 Dec 2017 09:02:11 +0000
Message-ID: <32249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32249
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhere between 2f1a818d00 and 4cbbecc85db NixOS has lost some core X11 fonts, apparently. The issue manifests itself on my system such that many programs don't start any more, complaining about missing fronts. The systemd journal doesn't offer much information, it just says:

     xsession[1377]: user error (createFontSet)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32249
