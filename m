From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ddar: move out of pythonPackages and fix tests
Date: Tue, 20 Feb 2018 19:39:00 +0000
Message-ID: <35235.c367094340@nixpkgs.nixlore.dev>
In-Reply-To: <35235@nixpkgs.nixlore.dev>
References: <35235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35235#issuecomment-367094340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35235&attempt_id=16712ef4-ec8e-41a9-babe-e35194fd45fb)

Partial log (click to expand)
```
  it_stores_from_a_file_with_a_name:               [PASS]
  it_deletes_a_member_in_the_middle_of_the_archive: [PASS]
  it_does_not_delete_used_blocks:                  [PASS]
  it_will_not_shell_out_for_source:                [PASS]
=========================================================yes: standard output: Broken pipe

Tests:   10 | Passed:  10 | Failed:   0
/nix/store/h7f9f42iyxw4dh215yhwplybz2zwd431-ddar-1.0
/nix/store/0lg5rfv45kizwhnpddp7lyvh2qz2p89v-roundup-0.0.6
/nix/store/wqadsavyl3kqn6pd7g52qvy5sssdp7b6-shocco-1.0
```
