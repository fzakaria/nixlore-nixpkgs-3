From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wafHook imports python2
Date: Mon, 23 Sep 2019 16:13:13 +0000
Message-ID: <69305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69305
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wafHook imports python2 in a way that is slightly obfuscated (my progrma relied on python3 but wafHook pulled a python2 interpreter), should we move it to pythonPackages instead to make the interpreter more explicit ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69305
