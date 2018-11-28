From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Wed, 28 Nov 2018 13:37:54 +0000
Message-ID: <51080.c442449261@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-442449261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=a69d8c86-19f2-41f3-a24c-8548eaa6a004)

Attempted: python2.pkgs.astunparse, python3.pkgs.astunparse, python2.pkgs.nbval, python3.pkgs.nbval, python2.pkgs.multiset, python3.pkgs.multiset, python3.pkgs.matchpy, python2.pkgs.hopcroftkarp, python3.pkgs.hopcroftkarp, python3.pkgs.pytest-mypy, python2.pkgs.perf, python3.pkgs.perf

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.matchpy, python2.pkgs.uarray, python3.pkgs.uarray

Partial log (click to expand)
```
/nix/store/aydm5lx73k0yfkvq1q79g1qsh4f511zx-python2.7-nbval-0.9.1
/nix/store/2yq55irl88nm2arwjkvbxa09yvhqi9ln-python3.7-nbval-0.9.1
/nix/store/3xwbpimfmh3m7as3x3kzc96ccbxyni8g-python2.7-multiset-2.1.1
/nix/store/nyni4djn8vmx23vsgn4g49aw3hksmxkv-python3.7-multiset-2.1.1
/nix/store/zn4khxcx29qjk5d6cgkgg8mksl4z6lbj-python3.7-matchpy-0.4.6
/nix/store/4mcs9c0kvzy55nv5kwpmaqg0jkr1knlv-python2.7-hopcroftkarp-1.2.4
/nix/store/gk53kbpbwfn3jldkdm02igamrsxqdsrp-python3.7-hopcroftkarp-1.2.4
/nix/store/1f5lwzj5hyi0784azcb9jsbns6q6wvbb-python3.7-pytest-mypy-0.3.2
/nix/store/bp1qxpm5by8nryjyahl86z9r149pr0r4-python2.7-perf-1.5.1
/nix/store/nabj1ms77k1vpwhlwiz3f2z01ax2jwzr-python3.7-perf-1.5.1
```
