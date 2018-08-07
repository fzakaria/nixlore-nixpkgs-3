From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 07:07:04 +0000
Message-ID: <44571.c410956220@nixpkgs.nixlore.dev>
In-Reply-To: <44571@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#issuecomment-410956220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44571&attempt_id=bb9e59f8-3eae-4710-a8bb-cd5011006478)

Attempted: python2.pkgs.pymysql, python3.pkgs.pymysql, mycli

Partial log (click to expand)
```
test/test_prompt_utils.py .                                              [ 72%]
test/test_smart_completion_public_schema_only.py ......................  [ 82%]
test/test_special_iocommands.py ......s...sssss                          [ 88%]
test/test_sqlexecute.py ssssssssssssssssssssssss                         [ 99%]
test/test_tabular_output.py s                                            [100%]

======== 187 passed, 59 skipped, 1 xfailed, 1 xpassed in 37.76 seconds =========
/nix/store/lw2mk8kllzm9f95n6fl4i1q4nhq7xzkl-python2.7-PyMySQL-0.9.2
/nix/store/bnvddjchn56ng9wymq2bslsmqd9x9avi-python3.6-PyMySQL-0.9.2
/nix/store/8pp84gs3iqdd6iwv77lid6dqdzf01i2n-mycli-1.17.0
```
