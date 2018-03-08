From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] behave: 1.2.5 -> 1.2.6
Date: Thu, 08 Mar 2018 09:24:02 +0000
Message-ID: <36359.c371429781@nixpkgs.nixlore.dev>
In-Reply-To: <36359@nixpkgs.nixlore.dev>
References: <36359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36359#issuecomment-371429781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36359&attempt_id=fbd4553c-81b7-4753-8fe1-f696ddfd7c30)

Partial log (click to expand)
```
tests/test_cardinality_field.py ..........................               [ 43%]
builder for '/nix/store/2fzc6pdvbgcbjrblrqd9aklh023rvgif-behave-1.2.6.drv' failed with exit code 1
tests/test_cfparse.py .........                                          [ 47%]
tests/test_parse_decorator.py .....                                      [ 50%]
tests/test_parse_type_parse.py ......................................... [ 71%]
.....................                                                    [ 82%]
tests/test_parse_util.py .................................               [100%]

========================== 192 passed in 2.59 seconds ==========================
[31;1merror:[0m build of '/nix/store/2fzc6pdvbgcbjrblrqd9aklh023rvgif-behave-1.2.6.drv', '/nix/store/vxl6yq830jxwxv658s00fgiz1p0w8mnn-papis-0.5.3.drv' failed
```
