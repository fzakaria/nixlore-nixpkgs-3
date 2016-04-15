From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.tests.printing.*-linux (cups) is failing
Date: Fri, 15 Apr 2016 22:06:47 +0000
Message-ID: <14748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14748
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably linked to `closure-size`.

http://hydra.nixos.org/build/34566747/nixlog/20/tail-reload

```
error: unit ‘cups.service’ is inactive and there are no pending jobs
unit ‘cups.service’ is inactive and there are no pending jobs
```

@vcunat @edolstra @domenkozar @joachifm @abbradar 

Holding up #14595

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14748
