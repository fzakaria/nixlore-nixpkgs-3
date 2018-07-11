From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.5.1 -> 1.5.2
Date: Wed, 11 Jul 2018 13:35:35 +0000
Message-ID: <43354.c404171501@nixpkgs.nixlore.dev>
In-Reply-To: <43354@nixpkgs.nixlore.dev>
References: <43354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43354#issuecomment-404171501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43354&attempt_id=e328726c-0357-4744-8515-a0c904019c2c)

Attempted: conan

Partial log (click to expand)
```
test_cross_remotes (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_invalid_tracer (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok

----------------------------------------------------------------------
Ran 8 tests in 20.202s

OK
/nix/store/jv88cfnqy7vb9qgyq26y8b3y6p6r3g25-conan-1.5.2
```
