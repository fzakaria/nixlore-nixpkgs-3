From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-open fail to open files with mupdf
Date: Fri, 07 Aug 2015 04:50:38 +0000
Message-ID: <9151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9151
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When setting mupdf as the default apllication for pdf, `xdg-open` fails.

```
xdg-open ~/Downloads/ApplicativeFunctorsInHaskell.pdf
START /nix/store/vrsj84cnh8dzks6nxplcw5n6wgd54brm-mupdf-1.7a/bin/mupdf-x11 ~/Downloads/ApplicativeFunctorsInHaskell.pdf
error: cannot open 
error: cannot load document ''
mupdf: error: cannot open document
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9151
