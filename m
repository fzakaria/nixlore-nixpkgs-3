From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs1770gain: 0.4.12 -> 0.5.0
Date: Wed, 17 Oct 2018 16:26:32 +0000
Message-ID: <48628.c430696497@nixpkgs.nixlore.dev>
In-Reply-To: <48628@nixpkgs.nixlore.dev>
References: <48628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48628#issuecomment-430696497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48628&attempt_id=f7ca0968-e46b-4ed0-9565-9bbeb7924739)

Attempted: bs1770gain, beets

Partial log (click to expand)
```
test_subcommand_update_database_false (test.test_zero.ZeroPluginTest) ... ok
test_subcommand_update_database_true (test.test_zero.ZeroPluginTest) ... ok
test_whitelist_and_blacklist (test.test_zero.ZeroPluginTest) ... ok

----------------------------------------------------------------------
Ran 1796 tests in 120.803s

OK (SKIP=18)
/nix/store/bvkyaq9rd1fhpq61a6lggml7dn4zbvzh-bs1770gain-0.5.0
/nix/store/kjxwc82yy1j0x9qbmv4i6s24x1lsjgac-beets-1.4.7
```
