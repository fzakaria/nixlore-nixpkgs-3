From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rdfind:_1.3.4_=E2=86=92_1.3.5?=
Date: Wed, 01 Nov 2017 14:36:19 +0000
Message-ID: <31093.c341124452@nixpkgs.nixlore.dev>
In-Reply-To: <31093@nixpkgs.nixlore.dev>
References: <31093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31093#issuecomment-341124452
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
$ ./result/bin/rdfind --version
This is rdfind version 1.3.5

$ ./result/bin/rdfind -n true ~
(DRYRUN MODE) Now scanning "/home/demo", found 17209 files.
(DRYRUN MODE) Now have 17209 files in total.
(DRYRUN MODE) Removed 0 files due to nonunique device and inode.
(DRYRUN MODE) Now removing files with zero size from list...removed 15 files
(DRYRUN MODE) Total size is 443763317 bytes or 423 MiB
(DRYRUN MODE) Now sorting on size:removed 2470 files due to unique sizes from list.14724 files left.
(DRYRUN MODE) Now eliminating candidates based on first bytes:removed 13304 files from list.1420 files left.
(DRYRUN MODE) Now eliminating candidates based on last bytes:removed 351 files from list.1069 files left.
(DRYRUN MODE) Now eliminating candidates based on md5 checksum:removed 115 files from list.954 files left.
(DRYRUN MODE) It seems like you have 954 files that are not unique
(DRYRUN MODE) Totally, 39 MiB can be reduced.
(DRYRUN MODE) Now making results file results.txt

```
