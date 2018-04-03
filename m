From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] weechat: allow specifying dicts for spellchecking
Date: Tue, 03 Apr 2018 13:35:22 +0000
Message-ID: <38393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38393
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use as so:

```nix 
weechat = super.weechat.override {
 weechatEnchantHunspellDicts = [pkgs.hunspellDicts.en-us];
}
```

```nix 
weechat = super.weechat.override {
 weechatAspellDicts = [pkgs.aspellDicts.en];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38393
base-commit: 38d0e1ddf54619ec05140f5b03dc281f05ea6606
