From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: TeX Live package xdvi-22.87.03 is missing hash!
Date: Thu, 14 Dec 2017 12:16:11 +0000
Message-ID: <32661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32661
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs at 8cdd9d56de158550ed6cc307c85df4d2462b5e01 cannot evaluate:

    texlive.combine {
      inherit (self.texlive) scheme-medium xdvi 
    };

Cc: @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32661
