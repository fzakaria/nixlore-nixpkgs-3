From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: byobu: wrong python path
Date: Tue, 15 Sep 2015 01:43:39 +0000
Message-ID: <9865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9865
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Launching `byobu` returns an error:

```
# byobu
/run/current-system/sw/bin/byobu-select-session: /nix/store/0xcd1mkrjzpc2d215q8bi20zral1c05n-byobu-5.87/lib/byobu/include/select-session.py: /usr/bin/python: bad interpreter: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9865
