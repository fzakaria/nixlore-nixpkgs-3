From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 08:22:43 +0000
Message-ID: <44571.c410975679@nixpkgs.nixlore.dev>
In-Reply-To: <44571@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#issuecomment-410975679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44571&attempt_id=b68a6c86-4a29-48ad-9326-e50e9a8f9309)

Attempted: mycli

Partial log (click to expand)
```
test/test_naive_completion.py ....                                       [ 61%]
test/test_parseutils.py .............X.........                          [ 72%]
test/test_prompt_utils.py .                                              [ 72%]
test/test_smart_completion_public_schema_only.py ......................  [ 82%]
test/test_special_iocommands.py ......s...sssss                          [ 88%]
test/test_sqlexecute.py ssssssssssssssssssssssss                         [ 99%]
test/test_tabular_output.py s                                            [100%]

======== 187 passed, 59 skipped, 1 xfailed, 1 xpassed in 39.26 seconds =========
/nix/store/d3bj0qrl37l1zr95riy79hm4p00gxb7k-mycli-1.17.0
```
