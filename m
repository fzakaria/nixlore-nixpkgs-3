From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: synergy: Version information in default.nix wrong
Date: Thu, 04 Sep 2014 16:36:27 +0000
Message-ID: <3967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3967
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For synergy, the `default.nix` says

```
name = "synergy-1.5.1";
```

but running `synergy --version` says `synergyc 1.4.17, protocol version 1.5`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3967
