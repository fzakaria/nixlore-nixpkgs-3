From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.4.4 -> 1.4.5
Date: Sun, 24 Jun 2018 09:58:29 +0000
Message-ID: <42517.c399744292@nixpkgs.nixlore.dev>
In-Reply-To: <42517@nixpkgs.nixlore.dev>
References: <42517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42517#issuecomment-399744292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42517&attempt_id=df8afe10-5a89-4b0d-b24f-3c46a64b0d0f)

Attempted: conan

Partial log (click to expand)
```
test_invalid_tracer (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_package_test (conans.test.integration.test_package_config_test.TestPackageConfigTest) ... ok

----------------------------------------------------------------------
Ran 8 tests in 101.936s

OK
/nix/store/fx8hz5bwr3n0i93i15f6721zlcawblb7-conan-1.4.5
```
