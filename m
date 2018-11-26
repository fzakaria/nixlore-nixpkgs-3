From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init targetcli and dependencies for lio iscsi target management
Date: Mon, 26 Nov 2018 21:20:15 +0000
Message-ID: <42543.c441802013@nixpkgs.nixlore.dev>
In-Reply-To: <42543@nixpkgs.nixlore.dev>
References: <42543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42543#issuecomment-441802013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42543&attempt_id=013ec473-7fa5-4318-a50b-11acc03c2655)

Attempted: python27Packages.configshell, python37Packages.configshell

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.rtslib, python37Packages.rtslib, targetcli

Partial log (click to expand)
```
running build_ext
/nix/store/yzdxaqyjpiygbaxb91nb723ghxa7f8fz-python3-3.7.1/lib/python3.7/unittest/loader.py:375: UserWarning: 'configshell' package name for configshell-fb is deprecated, please instead import 'configshell_fb'
  __import__(name)

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/zvykqzj17zqi9nn4rz9mqnzxv7vjk7xl-python2.7-configshell-1.1.fb25
/nix/store/zjkychznqfazwnfcmgi4hw3q1c8i9ig8-python3.7-configshell-1.1.fb25
```
