From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] Vdirsyncer update
Date: Mon, 23 Apr 2018 07:26:20 +0000
Message-ID: <39195.c383479978@nixpkgs.nixlore.dev>
In-Reply-To: <39195@nixpkgs.nixlore.dev>
References: <39195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39195#issuecomment-383479978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39195&attempt_id=c2bb4b96-cfcf-40ff-a34e-bb8800b40518)

Attempted: vdirsyncer

Partial log (click to expand)
```
tests/storage/dav/test_carddav.py ssssssssssssssssssssssssssss           [ 91%]
tests/storage/dav/test_main.py .................................         [100%]

=========================== slowest 3 test durations ===========================
1.16s call     tests/storage/test_filesystem.py::TestFilesystemStorage::test_generic[VTODO]
1.03s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VCARD]
0.95s call     tests/storage/test_http_with_singlefile.py::TestHttpStorage::test_generic[VTODO]
=================== 250 passed, 137 skipped in 32.14 seconds ===================
bash codecov.sh -c -F storage
/nix/store/33cvli4igbh5jxmkgps17m47qppw61ld-vdirsyncer-0.17.0a2
```
