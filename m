From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.4.4 -> 1.4.5
Date: Sun, 24 Jun 2018 09:57:03 +0000
Message-ID: <42517.c399744217@nixpkgs.nixlore.dev>
In-Reply-To: <42517@nixpkgs.nixlore.dev>
References: <42517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42517#issuecomment-399744217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42517&attempt_id=5c05fb94-ca72-46dc-abc1-a6434fafa87b)

Attempted: conan

Partial log (click to expand)
```
test_cross_remotes (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_invalid_tracer (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok

----------------------------------------------------------------------
Ran 8 tests in 23.195s

OK
/nix/store/gid7f7w71lbiissjcbjsjvlxhmix6i94-conan-1.4.5
```
