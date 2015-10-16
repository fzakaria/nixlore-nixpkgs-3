From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plugin "fancy" in Claws Mail is not working
Date: Fri, 16 Oct 2015 16:50:07 +0000
Message-ID: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `enablePluginFancy` enabled in my config:

``` nix
    packageOverrides = pkgs: {
     clawsMail = pkgs.clawsMail.override { enablePluginFancy = true; };
    };
```

after loading "Fancy" plugin and opening html email, it show page source instead of rendering html.

P.S.: I don't have this issue in arch linux.

/cc @khumba

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10421
