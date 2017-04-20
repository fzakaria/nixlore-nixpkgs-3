From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typeguard: init at 2.3.1
Date: Thu, 20 Apr 2017 21:12:00 +0000
Message-ID: <25040.c295915477@nixpkgs.nixlore.dev>
In-Reply-To: <25040@nixpkgs.nixlore.dev>
References: <25040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25040#issuecomment-295915477
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, after running the tests, I see this exception/stack trace but not sure why. `py.test` still succeeds though (returns 0):
```
============================= test session starts ==============================
platform linux -- Python 3.5.3, pytest-3.0.6, py-1.4.31, pluggy-0.4.0
rootdir: /tmp/nix-build-python3.5-typeguard-2.1.3.drv-0/typeguard-2.1.3, inifile: setup.cfg
collected 112 items

tests/test_typeguard.py ................................................................................................................

========================== 112 passed in 0.47 seconds ==========================
Exception ignored in: <function WeakValueDictionary.__init__.<locals>.remove at 0x7ffff3495ae8>
Traceback (most recent call last):
  File "/nix/store/76rgpkm1jqgqwz4bjnk8y37z29q82zgy-python3-3.5.3/lib/python3.5/weakref.py", line 117, in remove
TypeError: 'NoneType' object is not callable
Exception ignored in: <function WeakValueDictionary.__init__.<locals>.remove at 0x7ffff3495ae8>
Traceback (most recent call last):
  File "/nix/store/76rgpkm1jqgqwz4bjnk8y37z29q82zgy-python3-3.5.3/lib/python3.5/weakref.py", line 117, in remove
TypeError: 'NoneType' object is not callable
Exception ignored in: <function WeakValueDictionary.__init__.<locals>.remove at 0x7ffff3495ae8>
Traceback (most recent call last):
  File "/nix/store/76rgpkm1jqgqwz4bjnk8y37z29q82zgy-python3-3.5.3/lib/python3.5/weakref.py", line 117, in remove
TypeError: 'NoneType' object is not callable
/nix/store/2b8jvmvv1xp0pprx767v8jjby0q67pax-python3.5-typeguard-2.1.3
```
