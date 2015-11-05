From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skip broken pandas test when on python 3.5
Date: Thu, 05 Nov 2015 08:09:36 +0000
Message-ID: <10826.c153983286@nixpkgs.nixlore.dev>
In-Reply-To: <10826@nixpkgs.nixlore.dev>
References: <10826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10826#issuecomment-153983286
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/bin/sh: 1: /usr/lib//tcl8.6/tclConfig.sh: dpkg-architecture: not found
             gtk3cairo: no  [Requires cairocffi or pycairo to be installed.]
                gtkagg: no  [Requires pygtk]
Traceback (most recent call last):
  File "setup.py", line 271, in <module>
    result = package.check()
  File "/tmp/nix-build-python3.5-matplotlib-1.5.0.drv-0/matplotlib-1.5.0/setupext.py", line 520, in check
    additional_info = self.check_requirements()
  File "/tmp/nix-build-python3.5-matplotlib-1.5.0.drv-0/matplotlib-1.5.0/setupext.py", line 1319, in check_requirements
    ext = self.get_extension()
  File "/tmp/nix-build-python3.5-matplotlib-1.5.0.drv-0/matplotlib-1.5.0/setupext.py", line 1339, in get_extension
    self.add_flags(ext)
  File "/tmp/nix-build-python3.5-matplotlib-1.5.0.drv-0/matplotlib-1.5.0/setupext.py", line 1576, in add_flags
    result = self.parse_tcl_config(tcl_lib_dir, tk_lib_dir)
  File "/tmp/nix-build-python3.5-matplotlib-1.5.0.drv-0/matplotlib-1.5.0/setupext.py", line 1432, in parse_tcl_config
    tcl_config, 'TCL_LIB_SPEC').split()[0][2:].strip()
IndexError: list index out of range
```
