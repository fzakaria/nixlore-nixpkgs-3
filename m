From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.splot fails to build
Date: Wed, 21 Oct 2015 18:34:17 +0000
Message-ID: <10519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10519
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on the release-15.09 branch:

```
$ nix-env -iA nixos.haskellPackages.splot
...
Tools/StatePlot.hs:17:8:
    Could not find module ‘Data.ByteString.Lex.Double’
    Use -v to see a list of the files searched for.

Tools/SPlotMain.hs:24:8:
    Could not find module ‘Data.ByteString.Lex.Lazy.Double’
    Use -v to see a list of the files searched for.
builder for ‘/nix/store/dgqp2679sdca95dcjhai2x499zrki3cs-splot-0.3.12.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10519
