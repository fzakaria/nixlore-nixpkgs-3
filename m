From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update LLVM default 4 -> 5
Date: Tue, 09 Jan 2018 22:53:56 +0000
Message-ID: <33374.r87685214@nixpkgs.nixlore.dev>
In-Reply-To: <33374@nixpkgs.nixlore.dev>
References: <33374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33374#pullrequestreview-87685214
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this pulls in a bunch of extra stuff that shouldn't be in the darwin stdenv.

```
output '/nix/store/30md77sa06dyz4xck99fzfj8v9rwc6i2-stdenv-darwin' is not allowed to refer to the following paths:
	/nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools
	/nix/store/54dlyn7qxp4lpjk55a8fr4s8bcslyqvc-coreutils-8.29
	/nix/store/5jp8k3v9yi342wk1d34d9qqc8qycprh4-sqlite-3.21.0
	/nix/store/9b2kv6px747r7q3x33vd0msbsr747bms-gdbm-1.13
	/nix/store/d5wdi9cjqaq8052qdw4xi1vqk90630mc-python-2.7.14
	/nix/store/gy7qv8z26ig3dbg1g9g970ys01hnbvyq-readline-6.3p08
	/nix/store/m212ikxbnvhiycw54110v2bslclam2gs-gmp-6.1.2
	/nix/store/sa86zrsrn1m4ihm0r4159vxr029w8mh9-bzip2-1.0.6.0.1
	/nix/store/xy0jx6gkv4bjs8xyi52vwn0kn8anx3in-ncurses-5.9
```
