From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ddar: move out of pythonPackages and fix tests
Date: Tue, 20 Feb 2018 19:38:19 +0000
Message-ID: <35235.c367094107@nixpkgs.nixlore.dev>
In-Reply-To: <35235@nixpkgs.nixlore.dev>
References: <35235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35235#issuecomment-367094107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35235&attempt_id=22fbc511-c043-4677-9b53-52d216bef9a0)

Partial log (click to expand)
```
  it_stores_from_a_file_with_a_name:               [PASS]
  it_deletes_a_member_in_the_middle_of_the_archive: [PASS]
  it_does_not_delete_used_blocks:                  [PASS]
  it_will_not_shell_out_for_source:                [PASS]
yes: standard output: Broken pipe
=========================================================
Tests:   10 | Passed:  10 | Failed:   0
/nix/store/a6dmjklp36kl3ia3vb370dv0nszhx2hn-ddar-1.0
/nix/store/hpd1gcf4isx330gh5bacw5yfwigblbdc-roundup-0.0.6
/nix/store/ldliih4bikksk965kmkrzr65xwvhkddq-shocco-1.0
```
