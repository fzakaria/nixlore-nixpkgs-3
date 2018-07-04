From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.4.5 -> 1.5.1
Date: Wed, 04 Jul 2018 21:30:37 +0000
Message-ID: <43032.c402561897@nixpkgs.nixlore.dev>
In-Reply-To: <43032@nixpkgs.nixlore.dev>
References: <43032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43032#issuecomment-402561897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43032&attempt_id=220d82a9-3a39-4ec3-b70c-a7a993f35984)

Attempted: conan

Partial log (click to expand)
```
test_invalid_tracer (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_package_test (conans.test.integration.test_package_config_test.TestPackageConfigTest) ... ok

----------------------------------------------------------------------
Ran 8 tests in 102.288s

OK
/nix/store/na4b0pk0gfr1rbbfk0rm6d5g5qq4z88s-conan-1.5.1
```
