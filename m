From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] net_snmp: fix CVE-2018-18065
Date: Tue, 09 Oct 2018 22:07:51 +0000
Message-ID: <48125.c428369912@nixpkgs.nixlore.dev>
In-Reply-To: <48125@nixpkgs.nixlore.dev>
References: <48125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48125#issuecomment-428369912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48125&attempt_id=1759e216-e401-4236-907c-657aae573af8)

Attempted: net_snmp, nixos-container, tinc, vdirsyncer

The following builds were skipped because they don't evaluate on aarch64-linux: sbt

Partial log (click to expand)
```
=========================== slowest 3 test durations ===========================
0.09s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VCARD]
0.06s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VTODO]
0.06s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VEVENT]
=================== 193 passed, 102 skipped in 2.58 seconds ====================
bash codecov.sh -c -F storage
/nix/store/gzvpmg53pc4flzbf0dkfwa5s7lb9xgl9-net-snmp-5.7.3
/nix/store/db9jg788mw9z111vvkcza9b6nvj5ph2n-nixos-container
/nix/store/grqc6jyg2zvvmhrqqb32xmcb69ybp5yk-tinc-1.0.35
/nix/store/dfabh0w3lkxfzpshj7c12aj25xlp9v72-vdirsyncer-0.17.0a3
```
