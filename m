From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 06:46:21 +0000
Message-ID: <44571.c410951582@nixpkgs.nixlore.dev>
In-Reply-To: <44571@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#issuecomment-410951582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44571&attempt_id=549c783a-3e45-4985-b096-3495ce6b4e7b)

Attempted: python2.pkgs.cli-helpers, python3.pkgs.cli-helpers

Partial log (click to expand)
```
tests/tabular_output/test_delimited_output_adapter.py ..                 [ 23%]
tests/tabular_output/test_output_formatter.py ..........                 [ 44%]
tests/tabular_output/test_preprocessors.py .........s.sss.......         [ 89%]
tests/tabular_output/test_tabulate_adapter.py ..                         [ 93%]
tests/tabular_output/test_terminaltables_adapter.py .                    [ 95%]
tests/tabular_output/test_vertical_table_adapter.py ..                   [100%]

===================== 43 passed, 4 skipped in 2.42 seconds =====================
/nix/store/vmbqdprcz3m05q5qrrck03zwbg7k7515-python2.7-cli_helpers-1.0.2
/nix/store/qkmlm9lgb65xch5xnpahvfz1i89vgiw5-python3.6-cli_helpers-1.0.2
```
