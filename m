From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: skype: trying to read terms of service doesn't work out of the box
Date: Wed, 15 Jul 2015 17:07:42 +0000
Message-ID: <8846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8846
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/run/current-system/sw/bin/xdg-open: line 672: e/nix/store/yg3d4qnyvb74b4hmw4484cicwk0r74yn-gnugrep-2.21/bin/grep: No such file or directory
xdg-open: file 'http://ui.skype.com/ui/2/4.3.0.37/en/go/tou' does not exist
/run/current-system/sw/bin/xdg-open: line 672: e/nix/store/yg3d4qnyvb74b4hmw4484cicwk0r74yn-gnugrep-2.21/bin/grep: No such file or directory
xdg-open: file 'http://ui.skype.com/ui/2/4.3.0.37/en/go/privacy' does not exist
```

Not really sure how to handle this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8846
