From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] git: 2.17.1 -> 2.18.0
Date: Fri, 22 Jun 2018 15:58:59 +0000
Message-ID: <42376.c399491646@nixpkgs.nixlore.dev>
In-Reply-To: <42376@nixpkgs.nixlore.dev>
References: <42376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42376#issuecomment-399491646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42376&attempt_id=a449eb93-4905-40d4-b3c4-4cdb0f37a48e)

Attempted: git

Partial log (click to expand)
```
t6035-merge-dir-to-symlink.sh ...................... ok
t6036-recursive-corner-cases.sh .................... ok
t6037-merge-ours-theirs.sh ......................... ok
t6038-merge-text-auto.sh ........................... ok
t6039-merge-ignorecase.sh .......................... ok
t6040-tracking-info.sh ............................. ok
t6041-bisect-submodule.sh .......................... ok
t6042-merge-rename-corner-cases.sh ................. ok
building of '/nix/store/l0xnd6673k7sa7nwar6hihk3wsh9iczw-git-2.18.0.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/l0xnd6673k7sa7nwar6hihk3wsh9iczw-git-2.18.0.drv' failed
```
