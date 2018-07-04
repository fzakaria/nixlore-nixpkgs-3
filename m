From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.4.5 -> 1.5.1
Date: Wed, 04 Jul 2018 21:37:12 +0000
Message-ID: <43032.c402562588@nixpkgs.nixlore.dev>
In-Reply-To: <43032@nixpkgs.nixlore.dev>
References: <43032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43032#issuecomment-402562588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43032&attempt_id=60ce9269-fbe1-49e7-962b-971fd9da1d0f)

Attempted: conan

Partial log (click to expand)
```
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_test (conans.test.command.test_package_test.TestPackageTest) ... ok
test_with_path_errors_test (conans.test.command.test_package_test.TestPackageTest) ... ok

----------------------------------------------------------------------
Ran 8 tests in 66.075s

OK
/nix/store/c92p18la19jbr7ya0ml77gn6z9c9zagn-conan-1.5.1
```
