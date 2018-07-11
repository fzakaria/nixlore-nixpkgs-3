From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.5.1 -> 1.5.2
Date: Wed, 11 Jul 2018 13:37:54 +0000
Message-ID: <43354.c404172333@nixpkgs.nixlore.dev>
In-Reply-To: <43354@nixpkgs.nixlore.dev>
References: <43354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43354#issuecomment-404172333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43354&attempt_id=00b9f16e-190d-4adc-b9e5-f428dd1bc3bf)

Attempted: conan

Partial log (click to expand)
```
test_invalid_tracer (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_package_test (conans.test.integration.test_package_config_test.TestPackageConfigTest) ... ok

----------------------------------------------------------------------
Ran 8 tests in 112.685s

OK
/nix/store/zx0w3m7498y43289pxbvwgbd81zrcwbd-conan-1.5.2
```
