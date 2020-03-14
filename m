From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octoprint: 1.3.12 -> 1.4.0, use python3
Date: Sat, 14 Mar 2020 01:30:27 +0000
Message-ID: <82392.c598993331@nixpkgs.nixlore.dev>
In-Reply-To: <82392@nixpkgs.nixlore.dev>
References: <82392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82392#issuecomment-598993331
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not building for me... what could I be doing wrong?
```
Executing pipInstallPhase
/build/psutil-5.6.7/dist /build/psutil-5.6.7
ERROR: celery 4.4.1 has requirement kombu<4.7,>=4.6.8, but you'll have kombu 4.6.7 which is incompatible.
Installing collected packages: kombu
  Attempting uninstall: kombu
    Found existing installation: kombu 4.6.8
    Uninstalling kombu-4.6.8:
ERROR: Could not install packages due to an EnvironmentError: [Errno 13] Permission denied: 'METADATA'
Consider using the `--user` option or check the permissions.

builder for '/nix/store/zv99fq8qi7zpa169yvwhfzmszwjxrca9-python3.7-kombu-4.6.7.drv' failed with exit code 1
Requirement already satisfied: psutil==5.6.7 from file:///build/psutil-5.6.7/dist/psutil-5.6.7-cp37-cp37m-linux_x86_64.whl in /nix/store/qvpsgs0sl3sh3knm5b1ya49x5zlf9v6j-python3-3.7.6/lib/python3.7/site-packages (5.6.7)
/build/psutil-5.6.7
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lcxd30danasmmicmdi9varwwrv3dg5s6-python3.7-psutil-5.6.7
strip is /nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lcxd30danasmmicmdi9varwwrv3dg5s6-python3.7-psutil-5.6.7/lib
patching script interpreter paths in /nix/store/lcxd30danasmmicmdi9varwwrv3dg5s6-python3.7-psutil-5.6.7
checking for references to /build/ in /nix/store/lcxd30danasmmicmdi9varwwrv3dg5s6-python3.7-psutil-5.6.7...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
============================= test session starts ==============================
platform linux -- Python 3.7.6, pytest-5.3.5, py-1.8.1, pluggy-0.13.1
rootdir: /build/psutil-5.6.7
plugins: celery-4.4.1
collected 0 items                                                              

============================ no tests ran in 0.00s =============================
ERROR: file not found: /nix/store/lcxd30danasmmicmdi9varwwrv3dg5s6-python3.7-psutil-5.6.7/lib/python3.7/site-packages/psutil/tests/test_system.py

builder for '/nix/store/z110afrwszrzcg7j03swh0q21nvv5grb-python3.7-psutil-5.6.7.drv' failed with exit code 4
cannot build derivation '/nix/store/xgl6rwhxy7s26dasc4dq8k0kyb37h21k-python3.7-billiard-3.6.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3q5zfvzdys6ysqck251z9v8cbhia4275-python3.7-uvloop-0.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c9whs1mdkdl6czlvvvkvjhlh3ck571rc-python3.7-celery-4.4.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jlv0d2csprd1fqikv3rkhw6j32xayimg-python3.7-uvicorn-0.11.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/whx66y3za6l3wdmn4mcs0mmszlc8c53z-python3.7-sanic-19.6.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/crkci9aqbbydivasga88xqy51fd35xbb-python3.7-sentry-sdk-0.13.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nz2prqhddfk2z8mkq87d46m84lq2y6y8-OctoPrint-1.4.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/zwwg8kpn51xbnhdyi49xhqjrx25b8fgp-python2.7-OctoPrintPlugin-MQTT-0.8.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/47aq9d2pmi640sq151miy8652xsnpm19-python2.7-OctoPrintPlugin-PrintTimeGenius-2.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rprwixbq8ipmnrdzwhmal4p4qxyiraxk-python2.7-OctoPrintPlugin-STLViewer-0.4.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0qmrrx8dc1hrygmrjx09mshii3smqnc4-python2.7-OctoPrintPlugin-TitleStatus-0.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b5fl1nz3993jg79fpfrsiy6fs9hnl6zl-python-2.7.17-env.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nk315bmaq9i3vyh4z8bgg8zv0y75bibz-unit-octoprint.service.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gsrb8crgd27a77r7agjcixmx5i1xkrhm-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/60qix9xifzdybp532yb8fm7csp73ddk7-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ijl2pq1vy77njcd3czzbnkxgl7vhjs2a-nixos-system-whittles-iskandar-20.09.git.c6014c11ac0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ijl2pq1vy77njcd3czzbnkxgl7vhjs2a-nixos-system-whittles-iskandar-20.09.git.c6014c11ac0.drv' failed
```
Metadata:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.108, NixOS, 19.09.2229.d7843c8add6 (Loris)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2229.d7843c8add6"`
 - nixpkgs: `/home/alexj/Documents/Repositories/nixpkgs`
```
Relevant config:
```nix
{
  services.octoprint = {
    enable = true;
    plugins = plugins: with plugins; [
      mqtt titlestatus stlviewer printtimegenius
      abl-expert gcodeeditor simpleemergencystop
    ];
  };
}
```
