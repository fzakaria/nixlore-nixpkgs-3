From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cockpit
Date: Mon, 13 Jul 2020 17:24:26 +0000
Message-ID: <38161.c657688455@nixpkgs.nixlore.dev>
In-Reply-To: <38161@nixpkgs.nixlore.dev>
References: <38161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38161#issuecomment-657688455
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building
build flags: SHELL=/nix/store/5hplxs3kprdp6v62qk3di6a1m1s1paiq-bash-4.4-p23/bin/bash
  GEN      src/ws/mock-dbus-tests.h
Traceback (most recent call last):
  File "/nix/store/5zajbm8674d93nix4h8b0hxgglj2pbir-glib-2.64.3-dev/bin/gdbus-codegen", line 53, in <module>
    from codegen import codegen_main
  File "/nix/store/5zajbm8674d93nix4h8b0hxgglj2pbir-glib-2.64.3-dev/share/glib-2.0/codegen/codegen_main.py", line 24, in <module>
    import argparse
  File "/nix/store/jli50q24fvik6pfsnjs1jd90g3dy4p6y-python3-3.8.3/lib/python3.8/argparse.py", line 88, in <module>
    import re as _re
  File "/nix/store/jli50q24fvik6pfsnjs1jd90g3dy4p6y-python3-3.8.3/lib/python3.8/re.py", line 145, in <module>
    class RegexFlag(enum.IntFlag):
AttributeError: module 'enum' has no attribute 'IntFlag'
make: *** [Makefile:10639: src/ws/mock-dbus-tests.h] Error 1
error: --- Error ------------------------------------------------------------------------------------------ nix-build
error: --- Error --- nix-daemon
builder for '/nix/store/mdiihwskfp862y17wp70skdy74kh33v5-cockpit-222.1.drv' failed with exit code 2; last 10 log lines:
    File "/nix/store/5zajbm8674d93nix4h8b0hxgglj2pbir-glib-2.64.3-dev/bin/gdbus-codegen", line 53, in <module>
      from codegen import codegen_main
    File "/nix/store/5zajbm8674d93nix4h8b0hxgglj2pbir-glib-2.64.3-dev/share/glib-2.0/codegen/codegen_main.py", line 24, in <module>
      import argparse
    File "/nix/store/jli50q24fvik6pfsnjs1jd90g3dy4p6y-python3-3.8.3/lib/python3.8/argparse.py", line 88, in <module>
      import re as _re
    File "/nix/store/jli50q24fvik6pfsnjs1jd90g3dy4p6y-python3-3.8.3/lib/python3.8/re.py", line 145, in <module>
      class RegexFlag(enum.IntFlag):
  AttributeError: module 'enum' has no attribute 'IntFlag'
  make: *** [Makefile:10639: src/ws/mock-dbus-tests.h] Error 1
```
Seems like an error in the package itself.
