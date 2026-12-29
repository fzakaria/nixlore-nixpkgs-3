From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy: 7.3.19 -> 8.0.1
Date: Tue, 29 Dec 2026 00:05:24 +0000
Message-ID: <584977.c8168632019@nixpkgs.nixlore.dev>
In-Reply-To: <584977@nixpkgs.nixlore.dev>
References: <584977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584977#issuecomment-8168632019
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229000524.IqP0hsnC8MrAPH0J3PlmI6zTIGHBYLB-I_BnrbEfOKc@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584977`
Commit: `468fcbeea6d80879fb6e9dccfc4c5cb57019f711`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- cvs2svn

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- pypy310

  ⏩ 1 package blacklisted:

- tests.writers.simple.pypy3NoLibs

  ❌ 3 packages failed to build:

- pypy (pypy27, pypy2)
- pypy3 (pypy312)
- pypy311

  ✅ 1 package built:

- nixpkgs-manual

---
```
       > Running phase: installCheckPhase
       > Testing whether we can import modules
       > Traceback (most recent call last):
       >   File "<module>", line 1, in <module>
       >   File "/nix/store/nrqpik8z1fgclf1vmcas93jk54mxc8nf-pypy_prebuilt-8.0.1/lib-python/2.7/lib-tk/Tkinter.py", line 39, in <module>
       >     import _tkinter # If this fails your Python may not be configured for Tk
       >   File "/nix/store/nrqpik8z1fgclf1vmcas93jk54mxc8nf-pypy_prebuilt-8.0.1/lib_pypy/_tkinter/__init__.py", line 13, in <module>
       >     from .tklib_cffi import ffi as tkffi, lib as tklib
       > ImportError: unable to load extension module '/nix/store/nrqpik8z1fgclf1vmcas93jk54mxc8nf-pypy_prebuilt-8.0.1/lib_pypy/_tkinter/tklib_cffi.pypy-80.so': dlopen(/nix/store/nrqpik8z1fgclf1vmcas93jk54mxc8nf-pypy_prebuilt-8.0.1/lib_pypy/_tkinter/tklib_cffi.pypy-80.so, 0x0006): Library not loaded: /opt/homebrew/opt/tcl-tk@8/lib/libtcl8.6.dylib
       >   Referenced from: <8385D1C1-42C5-3584-BC9A-DC69C266CB3C> /nix/store/nrqpik8z1fgclf1vmcas93jk54mxc8nf-pypy_prebuilt-8.0.1/lib_pypy/_tkinter/tklib_cffi.pypy-80.so
       >   Reason: tried: '/opt/homebrew/opt/tcl-tk@8/lib/libtcl8.6.dylib' (no such file)
```
