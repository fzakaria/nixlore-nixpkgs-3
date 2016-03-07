From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latest Splix version breaks printing on Samsung ML-2510
Date: Mon, 07 Mar 2016 12:30:52 +0000
Message-ID: <13734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13734
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the current `master` branch`, printing with Splix + Cups is broken, apparently because of a version (string?) mismatch:

```
Samsung_ML-2510_Series-288      Unknown     Withheld    83k     Unknown     stopped 
"SpliX Invalid PPD file version: 2.0.0 but the PPD file is designed for SpliX V. SpliX V. 2.0.0"    
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13734
