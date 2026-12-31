From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fasm: init at 0.0.2-unstable-2023-10-09; prjxray: init at 0.9.2
Date: Thu, 31 Dec 2026 18:01:32 +0000
Message-ID: <590687.c8261671654@nixpkgs.nixlore.dev>
In-Reply-To: <590687@nixpkgs.nixlore.dev>
References: <590687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590687#issuecomment-8261671654
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590687`
Commit: `94f72ae4ef2d53e7e7d55aa12d2740ef60066dba`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python314Packages.fasm
- prjxray
- python313Packages.fasm

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- python314Packages.fasm
- python313Packages.fasm
- prjxray

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python314Packages.fasm
- python313Packages.fasm

---

python314Packages.fasm
<pre>  warn(
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1411, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1376, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1347, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 943, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 496, in _call_with_frames_removed
  File &quot;/nix/store/85189xwy6a0rvq0lfv9043y3sdq54311-python3.14-fasm-0.0.2-unstable-2023-10-09/lib/python3.14/site-packages/fasm/parser/antlr.py&quot;, line 22, in &lt;module&gt;
    from fasm.parser import antlr_to_tuple
ImportError: cannot import name &#x27;antlr_to_tuple&#x27; from &#x27;fasm.parser&#x27; (/nix/store/85189xwy6a0rvq0lfv9043y3sdq54311-python3.14-fasm-0.0.2-unstable-2023-10-09/lib/python3.14/site-packages/fasm/parser/__init__.py)</pre>

python313Packages.fasm
<pre>  warn(
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/khyj2shg77axjnbwyn30lqs6zkcz6yfr-python3-3.13.18/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/rci1vvnpcscr852mb8wmaqp4i5g8x24m-python3.13-fasm-0.0.2-unstable-2023-10-09/lib/python3.13/site-packages/fasm/parser/antlr.py&quot;, line 22, in &lt;module&gt;
    from fasm.parser import antlr_to_tuple
ImportError: cannot import name &#x27;antlr_to_tuple&#x27; from &#x27;fasm.parser&#x27; (/nix/store/rci1vvnpcscr852mb8wmaqp4i5g8x24m-python3.13-fasm-0.0.2-unstable-2023-10-09/lib/python3.13/site-packages/fasm/parser/__init__.py)</pre>

---

python314Packages.fasm
<pre>  warn(
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1411, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1376, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1347, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 943, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 496, in _call_with_frames_removed
  File &quot;/nix/store/nsy9vhpx56x9kinwkmp2japkpmnp508x-python3.14-fasm-0.0.2-unstable-2023-10-09/lib/python3.14/site-packages/fasm/parser/antlr.py&quot;, line 22, in &lt;module&gt;
    from fasm.parser import antlr_to_tuple
ImportError: cannot import name &#x27;antlr_to_tuple&#x27; from &#x27;fasm.parser&#x27; (/nix/store/nsy9vhpx56x9kinwkmp2japkpmnp508x-python3.14-fasm-0.0.2-unstable-2023-10-09/lib/python3.14/site-packages/fasm/parser/__init__.py)</pre>

python313Packages.fasm
<pre>  warn(
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/bf6635sibjy8mnby3qlwx8vrfq04c3gc-python3-3.13.18/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/mg6cv4vjn90ilwf5y00rlmy8c1p91n42-python3.13-fasm-0.0.2-unstable-2023-10-09/lib/python3.13/site-packages/fasm/parser/antlr.py&quot;, line 22, in &lt;module&gt;
    from fasm.parser import antlr_to_tuple
ImportError: cannot import name &#x27;antlr_to_tuple&#x27; from &#x27;fasm.parser&#x27; (/nix/store/mg6cv4vjn90ilwf5y00rlmy8c1p91n42-python3.13-fasm-0.0.2-unstable-2023-10-09/lib/python3.13/site-packages/fasm/parser/__init__.py)</pre>

---

python314Packages.fasm
<pre>  warn(
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1411, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1376, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1347, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 943, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 496, in _call_with_frames_removed
  File &quot;/nix/store/6zdx7v31lijnyzygx0vhp06350d7pgaw-python3.14-fasm-0.0.2-unstable-2023-10-09/lib/python3.14/site-packages/fasm/parser/antlr.py&quot;, line 22, in &lt;module&gt;
    from fasm.parser import antlr_to_tuple
ImportError: cannot import name &#x27;antlr_to_tuple&#x27; from &#x27;fasm.parser&#x27; (/nix/store/6zdx7v31lijnyzygx0vhp06350d7pgaw-python3.14-fasm-0.0.2-unstable-2023-10-09/lib/python3.14/site-packages/fasm/parser/__init__.py)</pre>

python313Packages.fasm
<pre>  warn(
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/y8pvrxb32y08psphid5l1h5m48g8q2kj-python3-3.13.18/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/4y61wn4ppsamgzl5vmnnw2gy0ah106jj-python3.13-fasm-0.0.2-unstable-2023-10-09/lib/python3.13/site-packages/fasm/parser/antlr.py&quot;, line 22, in &lt;module&gt;
    from fasm.parser import antlr_to_tuple
ImportError: cannot import name &#x27;antlr_to_tuple&#x27; from &#x27;fasm.parser&#x27; (/nix/store/4y61wn4ppsamgzl5vmnnw2gy0ah106jj-python3.13-fasm-0.0.2-unstable-2023-10-09/lib/python3.13/site-packages/fasm/parser/__init__.py)</pre>
