From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Mon, 02 Sep 2019 11:00:34 +0000
Message-ID: <67187.c527105317@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-527105317
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @tdenniston , 
I am trying to put together some details from my system:
**File system :** ZFS

**nixos-version**
19.09.git.57c3da07eb8M (Loris)

**uname -a**                                                                                                                                                                                     
Linux formbay-ml-2-C `4.19.46 #1` NixOS SMP Sat May 25 16:23:48 UTC 2019 x86_64 GNU/Linux

**command used for building tiledb**
nix-env -f /Projects/nixpkgs -iA tiledb
where /Projects/nixpkgs is path of nixpkgs

I am also attaching env output from my system in case you are able to find any odds.
[env_output.txt](https://github.com/NixOS/nixpkgs/files/3565605/env_output.txt)

Also I have tried to use command 
nix-build -A tiledb

but errors are still there.

Also there is one weird behaviour observed for tiledb_unit. **I am getting different test results on different runs.** 

Only 1 test failure :
[tiledb_unit_run_error_only_1_Fail.txt](https://github.com/NixOS/nixpkgs/files/3565688/tiledb_unit_run_error_only_1_Fail.txt)

11 Test Failures : 
[tiledb_unit_run_error_11_Fail.txt](https://github.com/NixOS/nixpkgs/files/3565692/tiledb_unit_run_error_11_Fail.txt)

Thanks.
