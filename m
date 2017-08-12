From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser broken on nixos-unstable
Date: Sat, 12 Aug 2017 22:56:51 +0000
Message-ID: <28214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28214
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 ❯ qutebrowser --backend webengine                                                                          [23:55:13]
Cannot mix incompatible Qt library (version 0x50900) with this library (version 0x50901)
[1]    6745 abort      qutebrowser --backend webengine
```

## Technical details

* System: 17.09pre112691.abdb58e407 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: 17.09pre112691.abdb58e407
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28214
