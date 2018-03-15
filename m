From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Locally pin deps, enable tests
Date: Thu, 15 Mar 2018 12:52:06 +0000
Message-ID: <37094.c373365301@nixpkgs.nixlore.dev>
In-Reply-To: <37094@nixpkgs.nixlore.dev>
References: <37094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37094#issuecomment-373365301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37094&attempt_id=938b8004-bcbc-4e89-a810-580be9f27905)

Attempted: conan

Partial log (click to expand)
```
test_invalid_tracer (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_package_test (conans.test.integration.test_package_config_test.TestPackageConfigTest) ... ok

----------------------------------------------------------------------
Ran 8 tests in 31.251s

OK
/nix/store/qvv4xwizn8xjw1jikgha7aa6bk6kxk0d-conan-1.1.1
```
