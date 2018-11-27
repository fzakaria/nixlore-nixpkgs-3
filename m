From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Tue, 27 Nov 2018 16:55:58 +0000
Message-ID: <51080.c442134215@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-442134215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=f69f04cc-ca36-46b6-a111-2bc162face5a)

Attempted: python2.pkgs.astunparse, python3.pkgs.astunparse, python2.pkgs.nbval, python3.pkgs.nbval, python2.pkgs.multiset, python3.pkgs.multiset, python3.pkgs.matchpy, python2.pkgs.hopcroftkarp, python3.pkgs.hopcroftkarp

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.matchpy, python2.pkgs.uarray, python3.pkgs.uarray

Partial log (click to expand)
```

/nix/store/mpxqfv031f9zgja1j0qg4593nn0l1mdw-python2.7-astunparse-1.6.1
/nix/store/k8ggf1jal0yvq28b0w699wafwhgidbqr-python3.7-astunparse-1.6.1
/nix/store/yfspwmvzi9y95347yg5dmkjh7p63n19n-python2.7-nbval-0.9.1
/nix/store/x9m2w315sfap4rmlycis27pzlx18mjjw-python3.7-nbval-0.9.1
/nix/store/3xwbpimfmh3m7as3x3kzc96ccbxyni8g-python2.7-multiset-2.1.1
/nix/store/nyni4djn8vmx23vsgn4g49aw3hksmxkv-python3.7-multiset-2.1.1
/nix/store/zn4khxcx29qjk5d6cgkgg8mksl4z6lbj-python3.7-matchpy-0.4.6
/nix/store/4mcs9c0kvzy55nv5kwpmaqg0jkr1knlv-python2.7-hopcroftkarp-1.2.4
/nix/store/gk53kbpbwfn3jldkdm02igamrsxqdsrp-python3.7-hopcroftkarp-1.2.4
```
