From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 06:54:51 +0000
Message-ID: <44571.c410953391@nixpkgs.nixlore.dev>
In-Reply-To: <44571@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#issuecomment-410953391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44571&attempt_id=980f0381-6bd9-4303-8b3d-573c25fd6bf2)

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

======== 187 passed, 59 skipped, 1 xfailed, 1 xpassed in 34.64 seconds =========
/nix/store/b7gig4m3vngywdd0mmhyxaarxjz1nb65-mycli-1.17.0
```
