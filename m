From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 1.1.1 -> 1.2.3
Date: Wed, 11 Apr 2018 12:00:53 +0000
Message-ID: <38757.c380426999@nixpkgs.nixlore.dev>
In-Reply-To: <38757@nixpkgs.nixlore.dev>
References: <38757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38757#issuecomment-380426999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38757&attempt_id=85d5c574-52e4-4582-8369-ea7e02092879)

Attempted: conan

Partial log (click to expand)
```
test_invalid_tracer (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_package_test (conans.test.integration.test_package_config_test.TestPackageConfigTest) ... ok

----------------------------------------------------------------------
Ran 8 tests in 88.363s

OK
/nix/store/vxvppviz6fyknr3isbsssh4i6wvwgsqf-conan-1.2.3
```
