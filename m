From: "mait" <mait@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'etc.environment' Is that typo? or ...
Date: Thu, 12 Dec 2013 08:34:58 +0000
Message-ID: <1363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1363
X-GitHub-Login: mait
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development.xml#L497

```
etc.environment
This set defines files in /etc. A typical use is:

environment.etc."os-release".text =
  ''
    NAME=NixOS
    ...
  '';
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1363
