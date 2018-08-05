From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fire: init at 0.1.3
Date: Sun, 05 Aug 2018 09:54:55 +0000
Message-ID: <44493.c410508654@nixpkgs.nixlore.dev>
In-Reply-To: <44493@nixpkgs.nixlore.dev>
References: <44493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44493#issuecomment-410508654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44493&attempt_id=f6fe8aca-2751-4ff1-b983-504522555894)

Attempted: python2.pkgs.fire, python3.pkgs.fire

Partial log (click to expand)
```
fire/inspectutils_test.py .........                                      [ 73%]
fire/interact_test.py ..                                                 [ 75%]
fire/parser_test.py ....................                                 [ 87%]
fire/test_components_test.py ..                                          [ 88%]
fire/testutils_test.py ...                                               [ 90%]
fire/trace_test.py ...............                                       [100%]

========================== 160 passed in 5.80 seconds ==========================
/nix/store/72hm611qi10qmhps0lxihl842k84nd9v-python2.7-fire-0.1.3
/nix/store/kbi1w6p2a05bpbj9dlyjhq6w27yq4lsy-python3.6-fire-0.1.3
```
