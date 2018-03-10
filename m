From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alot: move to own module
Date: Sat, 10 Mar 2018 12:58:15 +0000
Message-ID: <36746.c372027890@nixpkgs.nixlore.dev>
In-Reply-To: <36746@nixpkgs.nixlore.dev>
References: <36746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36746#issuecomment-372027890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36746&attempt_id=a9eaf546-92ce-44be-b28a-ba5aaeb4fd20)

Partial log (click to expand)
```
test_file (tests.utils.argparse_test.TestRequireFile) ... ok
test_validates (tests.utils.argparse_test.TestValidatedStore) ... ok
test_empty_strings_are_converted_to_empty_lists (tests.utils.configobj_test.TestForceList) ... ok
test_strings_are_converted_to_single_item_lists (tests.utils.configobj_test.TestForceList) ... ok

----------------------------------------------------------------------
Ran 71 tests in 0.020s

OK (expected failures=6)
/nix/store/ixdbynl5qr2qdnklnyxprpn40jg6qdwy-python2.7-alot-0.5.1
```
