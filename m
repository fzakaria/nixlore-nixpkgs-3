From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add use-pkgs-prefix option to update script
Date: Thu, 26 Mar 2020 00:32:27 +0000
Message-ID: <83334.c604160492@nixpkgs.nixlore.dev>
In-Reply-To: <83334@nixpkgs.nixlore.dev>
References: <83334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83334#issuecomment-604160492
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[17:20:02] jon@jon-desktop /home/jon/projects/nixpkgs (test-script)
$ ./maintainers/scripts/update-python-libraries --commit --use-pkgs-prefix pkgs/development/python-modules/**/default.nix
...
[update-python-script 9156f3cbad4] pythonPackages.zope.schema: 4.9.3 -> 6.0.0
 1 file changed, 2 insertions(+), 2 deletions(-)
INFO:root:Finished committing updates
INFO:root:492 package(s) updated
```
```
$ git log --oneline HEAD | head -20
9156f3cbad4 pythonPackages.zope.schema: 4.9.3 -> 6.0.0
42d7a37e52a pythonPackages.zope.proxy: 4.3.3 -> 4.3.5
3f5838aa6d9 pythonPackages.zope.interface: 4.7.1 -> 5.0.1
8ad8080368b pythonPackages.zope.i18nmessageid: 5.0.0 -> 5.0.1
7f36d871e1a pythonPackages.zope.configuration: 4.3.1 -> 4.4.0
2f78b59a302 pythonPackages.zope.component: 4.6 -> 4.6.1
2c2981cd02f pythonPackages.zipp: 0.6.0 -> 3.1.0
0c5873a9837 pythonPackages.zigpy-homeassistant: 0.11.0 -> 0.16.0
dc2449d1b3e pythonPackages.zict: 1.0.0 -> 2.0.0
fb23ecf5b3a pythonPackages.zha-quirks: 0.0.30 -> 0.0.37
f4f5ac4aa88 pythonPackages.zeroconf: 0.24.4 -> 0.24.5
23396dd6c76 pythonPackages.zarr: 2.3.2 -> 2.4.0
e87882d4d1e pythonPackages.yattag: 1.12.2 -> 1.13.2
01c225866f3 pythonPackages.yamllint: 1.20.0 -> 1.21.0
4553f72186b pythonPackages.xml2rfc: 2.37.3 -> 2.41.0
8ce3b655787 pythonPackages.xhtml2pdf: 0.2.3 -> 0.2.4
5424386a124 pythonPackages.xarray: 0.15.0 -> 0.15.1
91657568194 pythonPackages.wrapt: 1.11.2 -> 1.12.1
0d6a669fd65 pythonPackages.wptserve: 2.0 -> 3.0
5a9b924ebca pythonPackages.whisper: 1.1.6 -> 1.1.7
```
