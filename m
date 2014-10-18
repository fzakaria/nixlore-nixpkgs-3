From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipython3 does not seem to work
Date: Sat, 18 Oct 2014 15:01:54 +0000
Message-ID: <4582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4582
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
offlinehacker:traderbot/ $ ipython3 notebook                                              [17:00:00]
Traceback (most recent call last):
  File "/nix/store/hbhsb9kdhfhiaqil7irzbbvq9p344qlx-ipython-2.2.0/bin/.ipython3-wrapped", line 10, in <module>
    load_entry_point('ipython==2.2.0', 'console_scripts', 'ipython3')()
  File "/nix/store/kpcbbc1104jqd39njz1c709jlrmbkzfj-python3.4m-setuptools-5.8/lib/python3.4/site-packages/setuptools-5.8-py3.4.egg/pkg_resources.py", line 339, in load_entry_point
    return get_distribution(dist).load_entry_point(group, name)
  File "/nix/store/kpcbbc1104jqd39njz1c709jlrmbkzfj-python3.4m-setuptools-5.8/lib/python3.4/site-packages/setuptools-5.8-py3.4.egg/pkg_resources.py", line 2457, in load_entry_point
    return ep.load()
  File "/nix/store/kpcbbc1104jqd39njz1c709jlrmbkzfj-python3.4m-setuptools-5.8/lib/python3.4/site-packages/setuptools-5.8-py3.4.egg/pkg_resources.py", line 2171, in load
    ['__name__'])
  File "/nix/store/hbhsb9kdhfhiaqil7irzbbvq9p344qlx-ipython-2.2.0/lib/python3.4/site-packages/IPython/__init__.py", line 45, in <module>
    from .config.loader import Config
  File "/nix/store/hbhsb9kdhfhiaqil7irzbbvq9p344qlx-ipython-2.2.0/lib/python3.4/site-packages/IPython/config/__init__.py", line 16, in <module>
    from .application import *
  File "/nix/store/hbhsb9kdhfhiaqil7irzbbvq9p344qlx-ipython-2.2.0/lib/python3.4/site-packages/IPython/config/application.py", line 30, in <module>
    from IPython.external.decorator import decorator
  File "/nix/store/hbhsb9kdhfhiaqil7irzbbvq9p344qlx-ipython-2.2.0/lib/python3.4/site-packages/IPython/external/decorator/__init__.py", line 2, in <module>
    from decorator import *
  File "/nix/store/4qrydf9jv2sayp3743lzsysz59lj6dys-python2.7-decorator-3.4.0/lib/python2.7/site-packages/decorator.py", line 156
    exec code in evaldict
            ^
SyntaxError: Missing parentheses in call to 'exec'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4582
