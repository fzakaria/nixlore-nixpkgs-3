From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: remove $out/bin/__pycache__ in fixup phase
Date: Sun, 29 Oct 2017 11:32:18 +0000
Message-ID: <30915.r72694642@nixpkgs.nixlore.dev>
In-Reply-To: <30915@nixpkgs.nixlore.dev>
References: <30915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30915#pullrequestreview-72694642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    from _pytest.config import (
  File "/nix/store/i2dm10k5b1qch07pgjfmq8hkpqbsihin-python3.6-pytest-3.2.3/lib/python3.6/site-packages/_pytest/config.py", line 9, in <module>
    import py
ModuleNotFoundError: No module named 'py'
builder for ‘/nix/store/rw83k17p9c3cp1ya7vs5rbl9vx9z02hi-python3.6-cffi-1.11.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/6g25mvsb9n88z8mhrsabhjrs15ws2pw3-python3.6-cryptography-2.0.3.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/dh42gky3kpyj6frgvf1jfc7670qfbfp9-python3.6-pyOpenSSL-17.2.0.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/99ygxj0sfinc5scx7iyzz9pkikvd9814-python3.6-urllib3-1.22.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/cw4jmxc1q6svlms210qjaxrjjynw28mw-python3.6-requests-2.18.4.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/cw4jmxc1q6svlms210qjaxrjjynw28mw-python3.6-requests-2.18.4.drv’ failed
```
