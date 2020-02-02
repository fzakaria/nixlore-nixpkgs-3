From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.31.1 -> 2.33.1
Date: Sun, 02 Feb 2020 04:40:05 +0000
Message-ID: <78204.c581097660@nixpkgs.nixlore.dev>
In-Reply-To: <78204@nixpkgs.nixlore.dev>
References: <78204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78204#issuecomment-581097660
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a few failures with coreutils:
```
tests/misc/mknod.sh
tests/cp/parent-perm-race.sh
tests/mkdir/perm.sh
```

seems to be the same ones as grahamcofborg gets (x86_64-linux, NixOS)
