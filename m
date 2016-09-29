From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fava: init at 1.0
Date: Thu, 29 Sep 2016 14:55:18 +0000
Message-ID: <15785.c250490609@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785#issuecomment-250490609
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added some more patches here, but now I get the following error I do not understand:

```

fetching path ‘/nix/store/p5m4wkh3qrpcjfz5q5k1gfaw53ncjd82-beancount-2016-04-10-b5721f1c6f01bd168a5781652e5e3167f7f8ceb3’...

*** Downloading ‘https://cache.nixos.org/nar/0jyl865qx8f63j6wwn92rlf51z2vjccw5zhc8kjv6q5sbfcrnbpv.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/p5m4wkh3qrpcjfz5q5k1gfaw53ncjd82-beancount-2016-04-10-b5721f1c6f01bd168a5781652e5e3167f7f8ceb3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  722k  100  722k    0     0   216k      0  0:00:03  0:00:03 --:--:--  216k

building path(s) ‘/nix/store/r7hvwr656cf9q2xrphi3b7gfjjprklvh-fava-0.3.0’
unpacking sources
unpacking source archive /nix/store/hgajs0jhzdagrkl3k4xk9hvf3rkchi6i-v0.3.0.tar.gz
source root is fava-0.3.0
setting SOURCE_DATE_EPOCH to timestamp 1464077662 of file fava-0.3.0/tox.ini
patching sources
configuring
building
usage: nix_run_setup.py [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
   or: nix_run_setup.py --help [cmd1 cmd2 ...]
   or: nix_run_setup.py --help-commands
   or: nix_run_setup.py cmd --help

error: invalid command 'bdist_wheel'
builder for ‘/nix/store/wf2khqd5z72ak43p34j1q8d76pv2vqgj-fava-0.3.0.drv’ failed with exit code 1
error: build of ‘/nix/store/wf2khqd5z72ak43p34j1q8d76pv2vqgj-fava-0.3.0.drv’ failed

```
