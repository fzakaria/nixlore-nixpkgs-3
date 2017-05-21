From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: casperjs is broken in 17.03
Date: Sun, 21 May 2017 19:48:21 +0000
Message-ID: <25977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25977
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using http://nixos.org/channels/nixos-17.03/nixexprs.tar.xz `casperjs` fails with:

```
======================================================================
FAIL: test_node_module_require_json (__main__.RequireWithOnlyScriptNameTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "tests/clitests/runtests.py", line 258, in test_node_module_require_json
  File "tests/clitests/runtests.py", line 164, in assertCommandOutputEquals
AssertionError: u'Fontconfig error: line 1: no element found\nFontconfig error: Cannot load default config file\n42' != '42'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25977
