From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slock: cannot disable the out-of-memory killer for this process
Date: Fri, 04 Sep 2015 09:00:23 +0000
Message-ID: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Running [`slock`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/screensavers/slock/default.nix) as a normal user return the following error message:

```
slock
cannot disable the out-of-memory killer for this process
```

Running it as root or with `sudo` lock the screen as expected so it might be a permission issue.
- NixOS using unstable channel
- version: slock 1.2
- Store hash: 51aw7a7l3lv4gkryxab3z1fi4p2xrxl8-slock-1.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9656
