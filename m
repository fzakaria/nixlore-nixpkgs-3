From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cefpython3: init at 31.2
Date: Sat, 28 May 2016 09:38:33 +0000
Message-ID: <14514.c222299716@nixpkgs.nixlore.dev>
In-Reply-To: <14514@nixpkgs.nixlore.dev>
References: <14514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14514#issuecomment-222299716
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails for me with 

```
creating build/bdist.linux-x86_64/wheel/cefpython3-31.2.dist-info/WHEEL
glibPreInstallPhase
installing
/tmp/nix-build-python2.7-cefpython3-31.2.drv-0/cefpython3-31.2-linux64-setup/dist /tmp/nix-build-python2.7-cefpython3-31.2.drv-0/cefpython3-31.2-linux64-setup
Ignoring indexes: https://pypi.python.org/simple
Processing ./cefpython3-31.2-cp27-none-any.whl
Installing collected packages: cefpython3
Successfully installed cefpython3-31.2
/tmp/nix-build-python2.7-cefpython3-31.2.drv-0/cefpython3-31.2-linux64-setup
stat: No such file or directory
```
