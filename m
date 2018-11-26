From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init targetcli and dependencies for lio iscsi target management
Date: Mon, 26 Nov 2018 19:08:48 +0000
Message-ID: <42543.c441759242@nixpkgs.nixlore.dev>
In-Reply-To: <42543@nixpkgs.nixlore.dev>
References: <42543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42543#issuecomment-441759242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42543&attempt_id=ada02044-fbba-4f4e-a93d-7479dd63e422)

Attempted: python27Packages.configshell, python27Packages.rtslib, python37Packages.configshell, python37Packages.rtslib, targetcli

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/bdz7x5bvbmz87ydw0riamsgmsrzhwz09-python2.7-configshell-1.1.fb25
/nix/store/3v16za76zm84fz8dn2rq00djnblrhvna-python2.7-rtslib-2.1.fb69
/nix/store/y5k9h4in9is3yq0zn6153n5k75mnbdkx-python3.7-configshell-1.1.fb25
/nix/store/j8fpmas33m522qsqd817qks1fxfn2pdh-python3.7-rtslib-2.1.fb69
/nix/store/95qx5p29lw36ngy2q5ikwwjgby5vqris-targetcli-2.1.fb49
```
