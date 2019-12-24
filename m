From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Generated hardware-configuration.nix files use deprecated attribute
Date: Tue, 24 Dec 2019 12:12:30 +0000
Message-ID: <76391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76391
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated `hardware-configuration.nix` files still use the now deprecated `i18n.consoleFont` attribute (it should now be `console.font`). Because of this you get warnings such as below

```
trace: warning: The option `i18n.consoleFont' defined in `/etc/nixos/hardware-configuration.nix' has been renamed to `console.font'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76391
