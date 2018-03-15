From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Locally pin deps, enable tests
Date: Thu, 15 Mar 2018 12:50:06 +0000
Message-ID: <37094.c373364790@nixpkgs.nixlore.dev>
In-Reply-To: <37094@nixpkgs.nixlore.dev>
References: <37094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37094#issuecomment-373364790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37094&attempt_id=dffa6ffc-f142-4295-8214-2807c77d1ff1)

Attempted: conan

Partial log (click to expand)
```
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_package_test (conans.test.integration.test_package_config_test.TestPackageConfigTest) ... ok
test_something (conans.test.test_migration_default_profile.TestMigrationToDefaultProfile) ... ok

----------------------------------------------------------------------
Ran 8 tests in 19.467s

OK
/nix/store/nn5746gf23ym685067s9fw8gv464mwg5-conan-1.1.1
```
