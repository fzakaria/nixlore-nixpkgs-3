From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curtsies broken
Date: Wed, 02 May 2018 08:57:46 +0000
Message-ID: <39850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39850
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
building '/nix/store/x68zd6k4031mwhllk0pmkp9a0r5mvqi4-python3.6-curtsies-0.3.0.drv'...
unpacking sources
unpacking source archive /nix/store/05jpvm3bi1i2mf2xyb5jxy97d7vl43yn-curtsies-0.3.0.tar.gz
source root is curtsies-0.3.0
setting SOURCE_DATE_EPOCH to timestamp 1518568442 of file curtsies-0.3.0/setup.cfg
patching sources
configuring
building
pypandoc not installed, using file contents.
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/curtsies
copying curtsies/formatstring.py -> build/lib/curtsies
copying curtsies/curtsieskeys.py -> build/lib/curtsies
copying curtsies/escseqparse.py -> build/lib/curtsies
copying curtsies/window.py -> build/lib/curtsies
copying curtsies/termhelpers.py -> build/lib/curtsies
copying curtsies/fmtfuncs.py -> build/lib/curtsies
copying curtsies/input.py -> build/lib/curtsies
copying curtsies/formatstringarray.py -> build/lib/curtsies
copying curtsies/events.py -> build/lib/curtsies
copying curtsies/configfile_keynames.py -> build/lib/curtsies
copying curtsies/termformatconstants.py -> build/lib/curtsies
copying curtsies/__init__.py -> build/lib/curtsies
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/formatstring.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/curtsieskeys.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/escseqparse.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/window.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/termhelpers.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/fmtfuncs.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/input.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/formatstringarray.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/events.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/configfile_keynames.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/termformatconstants.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/__init__.py -> build/bdist.linux-x86_64/wheel/curtsies
running install_egg_info
running egg_info
writing curtsies.egg-info/PKG-INFO
writing dependency_links to curtsies.egg-info/dependency_links.txt
writing requirements to curtsies.egg-info/requires.txt
writing top-level names to curtsies.egg-info/top_level.txt
reading manifest file 'curtsies.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'curtsies.egg-info/SOURCES.txt'
Copying curtsies.egg-info to build/bdist.linux-x86_64/wheel/curtsies-0.3.0-py3.6.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/curtsies-0.3.0.dist-info/WHEEL
creating '/tmp/nix-build-python3.6-curtsies-0.3.0.drv-0/curtsies-0.3.0/dist/curtsies-0.3.0-py2.py3-none-any.whl' and adding '.' to it
adding 'curtsies/__init__.py'
adding 'curtsies/configfile_keynames.py'
adding 'curtsies/curtsieskeys.py'
adding 'curtsies/escseqparse.py'
adding 'curtsies/events.py'
adding 'curtsies/fmtfuncs.py'
adding 'curtsies/formatstring.py'
adding 'curtsies/formatstringarray.py'
adding 'curtsies/input.py'
adding 'curtsies/termformatconstants.py'
adding 'curtsies/termhelpers.py'
adding 'curtsies/window.py'
adding 'curtsies-0.3.0.dist-info/DESCRIPTION.rst'
adding 'curtsies-0.3.0.dist-info/metadata.json'
adding 'curtsies-0.3.0.dist-info/top_level.txt'
adding 'curtsies-0.3.0.dist-info/WHEEL'
adding 'curtsies-0.3.0.dist-info/METADATA'
adding 'curtsies-0.3.0.dist-info/RECORD'
installing
/tmp/nix-build-python3.6-curtsies-0.3.0.drv-0/curtsies-0.3.0/dist /tmp/nix-build-python3.6-curtsies-0.3.0.drv-0/curtsies-0.3.0
Processing ./curtsies-0.3.0-py2.py3-none-any.whl
Collecting typing (from curtsies==0.3.0)
  Could not find a version that satisfies the requirement typing (from curtsies==0.3.0) (from versions: )
No matching distribution found for typing (from curtsies==0.3.0)
builder for '/nix/store/x68zd6k4031mwhllk0pmkp9a0r5mvqi4-python3.6-curtsies-0.3.0.drv' failed with exit code 1
cannot build derivation '/nix/store/nxlv5jki34qkaqdzhbcl6g5yrx14vr6y-python3-3.6.4-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nxlv5jki34qkaqdzhbcl6g5yrx14vr6y-python3-3.6.4-env.drv' failed
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.git.ce0d9d6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - channels(coretemp): `"nixos-18.03.132192.ce0d9d638de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39850
