From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nox is broken
Date: Thu, 10 Dec 2015 10:34:21 +0000
Message-ID: <11594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11594
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-channel --list
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = (unset),
        LC_ALL = (unset),
        LC_CTYPE = "UTF-8",
        LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```
Ubuntu 14.04.

`nox nox`
```
Traceback (most recent call last):
  File "/nix/store/33pg4ryh11x02gikp0a5ivw2zshjd30h-nox-0.0.2/bin/.nox-wrapped", line 11, in <module>
    sys.exit(main())
  File "/nix/store/ljji9lp3iq57p1a1bj40iv1n3ilrsmxw-python3.4-click-5.1/lib/python3.4/site-packages/click/core.py", line 700, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/ljji9lp3iq57p1a1bj40iv1n3ilrsmxw-python3.4-click-5.1/lib/python3.4/site-packages/click/core.py", line 655, in main
    raise RuntimeError('Click will abort further execution '
RuntimeError: Click will abort further execution because Python 3 was configured to use ASCII as encoding for the environment. Either switch to Python 2 or consult http://click.pocoo.org/python3/ for mitigation steps.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11594
