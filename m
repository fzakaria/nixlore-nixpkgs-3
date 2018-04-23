From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] Vdirsyncer update
Date: Mon, 23 Apr 2018 07:57:37 +0000
Message-ID: <39195.c383487541@nixpkgs.nixlore.dev>
In-Reply-To: <39195@nixpkgs.nixlore.dev>
References: <39195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39195#issuecomment-383487541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39195&attempt_id=5ed52572-aef2-4daf-8012-e7773d7724cd)

Attempted: vdirsyncer

Partial log (click to expand)
```
tests/storage/dav/test_carddav.py ssssssssssssssssssssssssssss           [ 91%]
tests/storage/dav/test_main.py .................................         [100%]

=========================== slowest 3 test durations ===========================
0.11s call     tests/storage/test_http.py::test_list
0.08s call     tests/storage/test_http_with_singlefile.py::TestHttpStorage::test_generic[VCARD]
0.07s call     tests/storage/test_http_with_singlefile.py::TestHttpStorage::test_generic[VTODO]
=================== 250 passed, 137 skipped in 6.73 seconds ====================
bash codecov.sh -c -F storage
/nix/store/nzd7i9baqry66k10qnmk10dqn38b0wsr-vdirsyncer-0.17.0a2
```
