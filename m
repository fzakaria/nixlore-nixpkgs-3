From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 1.1.1 -> 1.2.3
Date: Thu, 12 Apr 2018 16:40:15 +0000
Message-ID: <38757.c380869363@nixpkgs.nixlore.dev>
In-Reply-To: <38757@nixpkgs.nixlore.dev>
References: <38757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38757#issuecomment-380869363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38757&attempt_id=2f4e36e0-3f0c-4ebf-9be4-0a28c3b8acb9)

Attempted: conan

Partial log (click to expand)
```
test_invalid_tracer (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_package_test (conans.test.integration.test_package_config_test.TestPackageConfigTest) ... ok

----------------------------------------------------------------------
Ran 8 tests in 88.261s

OK
/nix/store/54gpyybavx5qrir1sq4dn0ipkwcmdjsh-conan-1.2.3
```
