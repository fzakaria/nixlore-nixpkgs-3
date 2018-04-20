From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] Vdirsyncer update
Date: Fri, 20 Apr 2018 09:39:31 +0000
Message-ID: <39195.c383043493@nixpkgs.nixlore.dev>
In-Reply-To: <39195@nixpkgs.nixlore.dev>
References: <39195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39195#issuecomment-383043493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39195&attempt_id=f8b16cdd-b52b-4326-b028-fae577e75197)

Attempted: vdirsyncer

Partial log (click to expand)
```
tests/storage/dav/test_carddav.py ssssssssssssssssssssssssssss           [ 91%]
tests/storage/dav/test_main.py .................................         [100%]

=========================== slowest 3 test durations ===========================
1.16s call     tests/storage/test_filesystem.py::TestFilesystemStorage::test_generic[VCARD]
0.99s call     tests/storage/test_http_with_singlefile.py::TestHttpStorage::test_generic[VEVENT]
0.98s call     tests/storage/test_singlefile.py::TestSingleFileStorage::test_generic[VEVENT]
=================== 250 passed, 137 skipped in 31.52 seconds ===================
bash codecov.sh -c -F storage
/nix/store/y5b57mx9g5ww86f190rgimirn9js9wld-vdirsyncer-0.17.0a2
```
