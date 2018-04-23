From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] Vdirsyncer update
Date: Mon, 23 Apr 2018 07:51:33 +0000
Message-ID: <39195.c383486076@nixpkgs.nixlore.dev>
In-Reply-To: <39195@nixpkgs.nixlore.dev>
References: <39195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39195#issuecomment-383486076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39195&attempt_id=27d8e778-b124-4f31-8a47-5f90d0b05be7)

Attempted: vdirsyncer

Partial log (click to expand)
```
tests/storage/dav/test_carddav.py ssssssssssssssssssssssssssss           [ 91%]
tests/storage/dav/test_main.py .................................         [100%]

=========================== slowest 3 test durations ===========================
1.18s call     tests/storage/test_filesystem.py::TestFilesystemStorage::test_generic[VCARD]
0.98s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VTODO]
0.95s call     tests/storage/test_filesystem.py::TestFilesystemStorage::test_update_others_stay_the_same[VCARD]
=================== 250 passed, 137 skipped in 30.93 seconds ===================
bash codecov.sh -c -F storage
/nix/store/q18mlwp6rhbp7dv51bvmw7785q6ajxwn-vdirsyncer-0.17.0a2
```
