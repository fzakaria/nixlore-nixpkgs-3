From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pillow: Fix build on non-NixOS systems
Date: Mon, 05 Mar 2018 23:06:40 +0000
Message-ID: <36323.c370600172@nixpkgs.nixlore.dev>
In-Reply-To: <36323@nixpkgs.nixlore.dev>
References: <36323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36323#issuecomment-370600172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36323&attempt_id=ef4c056b-b9e3-490e-a441-f17d955ea864)

Partial log (click to expand)
```
Tests/test_tiff_ifdrational.py::Test_IFDRational::test_sanity PASSED     [ 99%]
Tests/test_util.py::TestUtil::test_deferred_error PASSED                 [ 99%]
Tests/test_util.py::TestUtil::test_is_directory PASSED                   [ 99%]
Tests/test_util.py::TestUtil::test_is_not_directory PASSED               [ 99%]
Tests/test_util.py::TestUtil::test_is_not_path PASSED                    [ 99%]
Tests/test_util.py::TestUtil::test_is_not_string_type PASSED             [ 99%]
Tests/test_util.py::TestUtil::test_is_path PASSED                        [ 99%]
Tests/test_util.py::TestUtil::test_is_string_type PASSED                 [100%]

=================== 935 passed, 109 skipped in 12.06 seconds ===================
```
