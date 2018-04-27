From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up labelImg
Date: Fri, 27 Apr 2018 02:08:29 +0000
Message-ID: <38716.c384842254@nixpkgs.nixlore.dev>
In-Reply-To: <38716@nixpkgs.nixlore.dev>
References: <38716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38716#issuecomment-384842254
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar When I try to do that, I get back this error:

```
installing ‘labelImg-1.6.0’
these derivations will be built:
  /nix/store/w3m3irdrbpz09chh8z8gq62cka34k9bc-labelImg-1.6.0.drv
building path(s) ‘/nix/store/80jy3lxqkwam0i2rzs2k5382jjm6yxr4-labelImg-1.6.0’
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
unpacking sources
unpacking source archive /nix/store/0p9hafga4v93sbqdfbjjm54lhmmqg9yw-v1.6.0.tar.gz
source root is labelImg-1.6.0
setting SOURCE_DATE_EPOCH to timestamp 1517212562 of file labelImg-1.6.0/tests/臉書.jpg
patching sources
configuring
building
pyrcc4 -py2 -o resources.py resources.qrc
/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
sh: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
... continues building here ...
```

In the build logs.
