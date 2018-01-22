From: "bryaan" <bryaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Importing multiple versions of python using new syntax
Date: Mon, 22 Jan 2018 21:29:44 +0000
Message-ID: <34165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34165
X-GitHub-Login: bryaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to install some python 3.5 and 2.7 libs alongside each other, but this file is invalid.  What is the right way to do it?
```nix
with import <nixpkgs> {};

python35.withPackages (ps: with ps; [ numpy toolz ])
python27.withPackages (ps: with ps; [ setuptools ])
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34165
