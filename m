From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init targetcli and dependencies for lio iscsi target management
Date: Mon, 26 Nov 2018 19:07:50 +0000
Message-ID: <42543.c441758923@nixpkgs.nixlore.dev>
In-Reply-To: <42543@nixpkgs.nixlore.dev>
References: <42543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42543#issuecomment-441758923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42543&attempt_id=f7f366f3-94dd-40a2-b7a9-ee91ca7d5e36)

Attempted: python27Packages.configshell, python27Packages.rtslib, python37Packages.configshell, python37Packages.rtslib, targetcli

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/ar8z1fdc3h91hnqjfacqjdhsawrjnx99-python2.7-configshell-1.1.fb25
/nix/store/76m11mbwn6wfqn7rbd2rrkpjmsf925wh-python2.7-rtslib-2.1.fb69
/nix/store/x4spylwch6as8q2n6jy82nqw04dzlw8i-python3.7-configshell-1.1.fb25
/nix/store/zlw0q3dbd31l6c9clhvyd5hgwx7sa6n2-python3.7-rtslib-2.1.fb69
/nix/store/q6bhd8s76mcx3qhrc36mqf90z6ss3rnp-targetcli-2.1.fb49
```
