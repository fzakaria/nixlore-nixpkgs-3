From: "jnsaff" <jnsaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Terragrunt: 0.12.16 -> 0.12.24
Date: Tue, 04 Jul 2017 11:32:35 +0000
Message-ID: <27081.c312855137@nixpkgs.nixlore.dev>
In-Reply-To: <27081@nixpkgs.nixlore.dev>
References: <27081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27081#issuecomment-312855137
X-GitHub-Login: jnsaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any way to rerun the check?

 it has failed with out of disk space error.
```ok  	github.com/hashicorp/terraform/helper/config	0.008s
parallel: Error: Output is incomplete. Cannot append to buffer file in /run/user/2000/nix-build-terraform-0.9.10.drv-0. Is the disk full?
parallel: Error: Change $TMPDIR with --tmpdir or use --compress.
Warning: unable to close filehandle properly: No space left on device during global destruction.
note: build failure may have been caused by lack of free disk space
builder for â€˜/nix/store/mdg4z1lhv4whwxl4zlhg2sbdhrkmjbj7-terraform-0.9.10.drvâ€™ failed with exit code 255
cannot build derivation â€˜/nix/store/k2yva5ib77rp9r4z1795b23yfcgn0p60-terragrunt-0.12.24.drvâ€™: 1 dependencies couldn't be built
[31;1merror:[0m build of â€˜/nix/store/k2yva5ib77rp9r4z1795b23yfcgn0p60-terragrunt-0.12.24.drvâ€™ failed
[31mThe invocation of "nix-build -A terragrunt /home/travis/.nox/nixpkgs" failed[0m

travis_time:end:061001b8:start=1499074101595585782,finish=1499074795300437599,duration=693704851817
[0K
[31;1mThe command "./maintainers/scripts/travis-nox-review-pr.sh nox pr" exited with 1.[0m

Done. Your build exited with 1.```
