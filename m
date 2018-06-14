From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.2.3 -> 1.4.4
Date: Thu, 14 Jun 2018 16:10:52 +0000
Message-ID: <42025.c397350842@nixpkgs.nixlore.dev>
In-Reply-To: <42025@nixpkgs.nixlore.dev>
References: <42025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42025#issuecomment-397350842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42025&attempt_id=1e2b8dd5-158e-4e04-a02c-f1ff2c193a99)

Attempted: conan

Partial log (click to expand)
```
test_cross_remotes (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_invalid_tracer (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_json (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok
test_only_download (conans.test.integration.test_build_info_extraction.MyBuildInfo) ... ok

----------------------------------------------------------------------
Ran 8 tests in 19.003s

OK
/nix/store/pdza6q7n1rywgra2022zvbi05fj47kjy-conan-1.4.4
```
