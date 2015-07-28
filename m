From: "CestDiego" <CestDiego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: deb is out of date and gives 404 not found
Date: Tue, 28 Jul 2015 02:58:04 +0000
Message-ID: <9021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9021
X-GitHub-Login: CestDiego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[![alt](https://i.imgur.com/KZyKnmC.png)](https://i.imgur.com/KZyKnmC.png)

with 

```
    nixpkgs.config = {
        chromium = {
            enablePepperFlash = true;
            enablePepperPDF = true;
        };
    };
```

This makes it download the google-chrome-stable deb file but the path is wrong..as in the AUR PKGBUILD https://aur.archlinux.org/packages/go/google-chrome/PKGBUILD they use

```
https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
```

And the other mirrors simply don't work either

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9021
