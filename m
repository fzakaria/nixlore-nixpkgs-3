From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: 0.6.15 -> 0.6.16
Date: Thu, 14 Jul 2016 07:55:03 +0000
Message-ID: <16929.c232590119@nixpkgs.nixlore.dev>
In-Reply-To: <16929@nixpkgs.nixlore.dev>
References: <16929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16929#issuecomment-232590119
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failures look unrelated:

```
You have exceeded the GitHub API rate limit. Try again in about an hour.
```

and

```
/nix/store/7gng3igf5gxhmb0d4hqq7k0xyip183x9-go-1.6.2/share/go/pkg/tool/linux_amd64/link: flushing $WORK/github.com/hashicorp/terraform/builtin/bins/provider-atlas/_obj/exe/a.out: write $WORK/github.com/hashicorp/terraform/builtin/bins/provider-atlas/_obj/exe/a.out: no space left on device

parallel: Error: Output is incomplete. Cannot append to buffer file in /run/user/1001/nix-build-go1.6-terraform-0.6.16.drv-0. Is the disk full?

parallel: Error: Change $TMPDIR with --tmpdir or use --compress.

Warning: unable to close filehandle properly: No space left on device during global destruction.

note: build failure may have been caused by lack of free disk space

builder for ‘/nix/store/wwpll5hbnhcxb8fxsj80yy2z24mc4in8-go1.6-terraform-0.6.16.drv’ failed with exit code 255

error: build of ‘/nix/store/wwpll5hbnhcxb8fxsj80yy2z24mc4in8-go1.6-terraform-0.6.16.drv’ failed

The invocation of "nix-build -A terraform /home/travis/.nox/nixpkgs" failed
```
