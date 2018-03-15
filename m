From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Locally pin deps, enable tests
Date: Thu, 15 Mar 2018 12:51:10 +0000
Message-ID: <37094.c373365076@nixpkgs.nixlore.dev>
In-Reply-To: <37094@nixpkgs.nixlore.dev>
References: <37094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37094#issuecomment-373365076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37094&attempt_id=8e178247-eada-40f9-8c14-22ba16ef9800)

Attempted: conan

Partial log (click to expand)
```
test_cross_remotes (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_invalid_tracer (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok

----------------------------------------------------------------------
Ran 8 tests in 5.824s

OK
/nix/store/j5rs2llvxlp4p5y2bhkpzc14ydcbs25f-conan-1.1.1
```
