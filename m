From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox 45.0.1 fails to compile
Date: Sat, 02 Apr 2016 17:46:43 +0000
Message-ID: <14402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14402
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- NixOS unstable
- Nix version: 1.11.2
## Describe your issue here

Compiling Firefox 45.0.1 with the following package override

```
firefox-unwrapped = pkgs.firefox-unwrapped.override {
  enableOfficialBranding = true;
};
```

Fails with the g++ error:

```
g++: internal compiler error: Killed (program cc1plus)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14402
