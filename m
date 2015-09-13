From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM autoLogin doesn't work
Date: Sun, 13 Sep 2015 20:26:51 +0000
Message-ID: <9843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9843
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my config:

```
services.xserver.displayManager.gdm = {
  enable = true;
  autoLogin.enable = true;
  autoLogin.user = "bfo";
};
```

I'm still presented with the login screen and have to type my password. Tested on git master (nixos-version => 16.03.git.bb1540c (Emu)).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9843
