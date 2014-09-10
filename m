From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python livestreamer tests broken in master
Date: Wed, 10 Sep 2014 01:54:07 +0000
Message-ID: <4022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4022
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
…
creating build/lib/livestreamer_cli/utils
copying src/livestreamer_cli/utils/stream.py -> build/lib/livestreamer_cli/utils
copying src/livestreamer_cli/utils/progress.py -> build/lib/livestreamer_cli/utils
copying src/livestreamer_cli/utils/named_pipe.py -> build/lib/livestreamer_cli/utils
copying src/livestreamer_cli/utils/player.py -> build/lib/livestreamer_cli/utils
copying src/livestreamer_cli/utils/http_server.py -> build/lib/livestreamer_cli/utils
copying src/livestreamer_cli/utils/__init__.py -> build/lib/livestreamer_cli/utils
running tests
building wordlist2dawg.o
 g++ -DHAVE_CONFIG_H -I. -I..  -O3 -DNDEBUG -DUSE_STD_NAMESPACE -I../ccmain -I../api -I../ccutil -I../ccstruct -I../image -I../viewer -I../textord -I../dict -I../classify -I../display -I../wordrec -I../cutil -I/nix/store/7z6w142wvp3zi07xn1r23srm4fh9l6ps-leptonica-1.69/include/leptonica  -g -O2 -c -o wordlist2dawg.o wordlist2dawg.cpp
running test
Searching for singledispatch

Note: Bypassing https://pypi.python.org/simple/singledispatch/ (disallowed host; see http://bit.ly/1dg9ijs for details).

Couldn't find index page for 'singledispatch' (maybe misspelled?)
Scanning index of all packages (this may take a while)

Note: Bypassing https://pypi.python.org/simple/ (disallowed host; see http://bit.ly/1dg9ijs for details).

No local packages or download links found for singledispatch
error: Could not find suitable distribution for Requirement.parse('singledispatch')
builder for `/nix/store/z0296kwklkcqd6x2zf7ycmaz0kkijw8c-python2.7-livestreamer-1.10.2.drv' failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4022
