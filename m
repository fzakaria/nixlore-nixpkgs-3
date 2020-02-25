From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNS3 GUI doesn't launch
Date: Tue, 25 Feb 2020 19:42:06 +0000
Message-ID: <81048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81048
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When launching the gns3 gui by running `gns3`, there is a stacktrace.

**To Reproduce**
Steps to reproduce the behavior:
1. Install the `gns3-gui` package
2. Run `gns3`

**Expected behavior**
GNS3 Opens

**What actually happens**
```
tristan@luna:~$ gns3
Traceback (most recent call last):
  File "/nix/store/zl1l3nrhc4lf7ibzn1ws97nwi0ikglmd-python3.7-gns3-gui-2.1.21/bin/.gns3-wrapped", line 7, in <module>
    from gns3.main import main
  File "/nix/store/zl1l3nrhc4lf7ibzn1ws97nwi0ikglmd-python3.7-gns3-gui-2.1.21/lib/python3.7/site-packages/gns3/main.py", line 40, in <module>
    from gns3.utils.get_resource import get_resource
  File "/nix/store/zl1l3nrhc4lf7ibzn1ws97nwi0ikglmd-python3.7-gns3-gui-2.1.21/lib/python3.7/site-packages/gns3/utils/get_resource.py", line 21, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81048
