From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] net_snmp: fix CVE-2018-18065
Date: Tue, 09 Oct 2018 22:44:22 +0000
Message-ID: <48125.c428378524@nixpkgs.nixlore.dev>
In-Reply-To: <48125@nixpkgs.nixlore.dev>
References: <48125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48125#issuecomment-428378524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48125&attempt_id=68ea4764-232b-431a-bfcf-95fe5a18b1f4)

Attempted: net_snmp, nixos-container, sbt, tinc, vdirsyncer

Partial log (click to expand)
```
0.24s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VCARD]
0.19s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VTODO]
0.18s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VEVENT]
=================== 193 passed, 102 skipped in 3.69 seconds ====================
bash codecov.sh -c -F storage
/nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3
/nix/store/5ir05xp7nf25ajh68y4gsbnbsagy3y50-nixos-container
/nix/store/j3dzpr82l8j46s7s9cqhm61nrkrfnzhd-sbt-1.2.4
/nix/store/pj15a47s2wdza9appbh1hldn7jhas1j2-tinc-1.0.35
/nix/store/g5n04crz82f5a38g22wb3z6f82srf0rb-vdirsyncer-0.17.0a3
```
