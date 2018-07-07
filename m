From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-vint: 0.3.18 -> 0.3.19
Date: Sat, 07 Jul 2018 22:05:18 +0000
Message-ID: <43152.c403245825@nixpkgs.nixlore.dev>
In-Reply-To: <43152@nixpkgs.nixlore.dev>
References: <43152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43152#issuecomment-403245825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43152&attempt_id=8d35b5c5-9956-4a0b-9399-b69098d300b4)

Attempted: vim-vint

Partial log (click to expand)
```
test/unit/vint/linting/config/test_config_util.py .......                [ 96%]
test/unit/vint/linting/formatter/test_formatter.py ..                    [ 96%]
test/unit/vint/linting/formatter/test_json_formatter.py .                [ 97%]
test/unit/vint/linting/policy/test_abstract_policy.py ...                [ 98%]
test/unit/vint/linting/policy/reference/test_googlevimscriptstyleguide.py . [ 98%]
                                                                         [ 98%]
test/unit/vint/utils/test_array.py ...                                   [100%]

================== 262 passed, 10 deselected in 9.01 seconds ===================
/nix/store/bvpdpdglbybxaip0pkq6dww6cbinc4wy-vim-vint-0.3.19
```
