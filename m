From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esptool's espefuse.py doesn't work
Date: Thu, 17 Sep 2020 14:41:37 +0000
Message-ID: <82965.c694282450@nixpkgs.nixlore.dev>
In-Reply-To: <82965@nixpkgs.nixlore.dev>
References: <82965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82965#issuecomment-694282450
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Still relevant!
```
> nix-shell -p esptool
these paths will be fetched (0.13 MiB download, 0.70 MiB unpacked):
  /nix/store/09z3hybpbsza7fs7ra4jd22wjynxy9zq-python3.8-pyaes-1.6.1
  /nix/store/yyb51l487y3rihg2dgzlzqa6m6nwxkyc-esptool-2.7
copying path '/nix/store/09z3hybpbsza7fs7ra4jd22wjynxy9zq-python3.8-pyaes-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/yyb51l487y3rihg2dgzlzqa6m6nwxkyc-esptool-2.7' from 'https://cache.nixos.org'...

[nix-shell:~]$ espefuse.py
Traceback (most recent call last):
  File "/nix/store/yyb51l487y3rihg2dgzlzqa6m6nwxkyc-esptool-2.7/bin/.espefuse.py-wrapped", line 27, in <module>
    import esptool
  File "/nix/store/yyb51l487y3rihg2dgzlzqa6m6nwxkyc-esptool-2.7/bin/esptool.py", line 2
    export PATH='/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin:/nix/store/yyb51l487y3rihg2dgzlzqa6m6nwxkyc-esptool-2.7/bin:/nix/store/18xk8vr4zn8xvzv03bwylrqdjz8sqjwd-python3.8-pyserial-3.4/bin'${PATH:+':'}$PATH
           ^
SyntaxError: invalid syntax
```
