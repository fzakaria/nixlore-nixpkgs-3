From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchurl: support executables
Date: Tue, 19 Jan 2016 10:18:40 +0000
Message-ID: <12469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12469
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example:

```
pkgs.fetchurl {
   url = "https://raw.githubusercontent.com/SnabbCo/snabbswitch/681129bb42de87eba957d947f6ee7a1d387f6a6d/src/scripts/snabb_bot.sh";
   sha256 = "0jhzqdmqdcmi9kk3vp6lx48d8pm8ai3g95a255lhdlnw7n3886nz";
   executable = true;
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12469
base-commit: cdd07d166b4a62dbc5ec595343fcc0822b05732a
