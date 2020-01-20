From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sta: init at 2016-01-25
Date: Mon, 20 Jan 2020 23:11:08 +0000
Message-ID: <78141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78141
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adds [sta](https://github.com/simonccarter/sta), which allows easy calculation of stats with the CLI, e.g.
```
$ cat /dev/random | tr -cd '[:digit:]\n' | head | cut -b-4 | sta
N	min	max	sum	mean	sd	sderr	
9	2	8793	31871	3541.22	3455.11	1151.7
```

###### Things done

- [x] Built and tested on Linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78141
base-commit: a7a85a015c4032f7ea84b964b6ee67900739997f
