From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.2.3 -> 1.4.4
Date: Thu, 14 Jun 2018 16:12:22 +0000
Message-ID: <42025.c397351363@nixpkgs.nixlore.dev>
In-Reply-To: <42025@nixpkgs.nixlore.dev>
References: <42025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42025#issuecomment-397351363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42025&attempt_id=8d47cbd2-d128-4e50-bd9f-aa65ca5803cc)

Attempted: conan

Partial log (click to expand)
```
test_invalid_tracer (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_package_test (conans.test.integration.test_package_config_test.TestPackageConfigTest) ... ok

----------------------------------------------------------------------
Ran 8 tests in 100.365s

OK
/nix/store/lpbaby8ix2jakvg35dsciv7hk4sv9mxs-conan-1.4.4
```
