From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alot: move to own module
Date: Sat, 10 Mar 2018 12:57:33 +0000
Message-ID: <36746.c372027849@nixpkgs.nixlore.dev>
In-Reply-To: <36746@nixpkgs.nixlore.dev>
References: <36746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36746#issuecomment-372027849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36746&attempt_id=e64a2d53-f979-4672-9e8a-42630275bb3f)

Partial log (click to expand)
```
test_same_address_with_different_name_is_detected (tests.commands.thread_test.Test_ensure_unique_address) ... ok
test_unique_lists_are_unchanged (tests.commands.thread_test.Test_ensure_unique_address) ... ok
test_create_save_attachment_command_with_arguments (tests.commands.init_test.TestCommandFactory) ... ok
test_look_up_save_attachment_command_in_thread_mode (tests.commands.init_test.TestLookupCommand) ... ok

----------------------------------------------------------------------
Ran 71 tests in 0.068s

OK (expected failures=6)
/nix/store/k2g4dhg4rcrwv8pxjrx5x2lqd242srga-python2.7-alot-0.5.1
```
