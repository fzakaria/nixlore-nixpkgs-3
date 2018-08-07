From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 06:45:43 +0000
Message-ID: <44571.c410951433@nixpkgs.nixlore.dev>
In-Reply-To: <44571@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#issuecomment-410951433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44571&attempt_id=5f7bdf0d-d084-4aea-a3b6-c31cb5499524)

Attempted: python2.pkgs.cli-helpers, python3.pkgs.cli-helpers

Partial log (click to expand)
```
tests/tabular_output/test_delimited_output_adapter.py ..                 [ 23%]
tests/tabular_output/test_output_formatter.py ..........                 [ 44%]
tests/tabular_output/test_preprocessors.py .........s.sss.......         [ 89%]
tests/tabular_output/test_tabulate_adapter.py ..                         [ 93%]
tests/tabular_output/test_terminaltables_adapter.py .                    [ 95%]
tests/tabular_output/test_vertical_table_adapter.py ..                   [100%]

===================== 43 passed, 4 skipped in 0.19 seconds =====================
/nix/store/fasxqcn046r34k8rxzc2lmllqn1rkgzm-python2.7-cli_helpers-1.0.2
/nix/store/f69fw507vkv17zw14fhmlrsaqls1z6kv-python3.6-cli_helpers-1.0.2
```
