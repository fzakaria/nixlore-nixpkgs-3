From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-sql-proxy: init at 1.11
Date: Mon, 05 Mar 2018 23:14:39 +0000
Message-ID: <36358.c370601903@nixpkgs.nixlore.dev>
In-Reply-To: <36358@nixpkgs.nixlore.dev>
References: <36358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36358#issuecomment-370601903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36358&attempt_id=c4815010-51ef-4141-b499-ffe43175b92f)

Partial log (click to expand)
```
removing `.git'...
remote: Total 928 (delta 117), reused 533 (delta 117)
Receiving objects: 100% (928/928), 6.32 MiB | 3.12 MiB/s, done.
Resolving deltas: 100% (117/117), done.
From https://code.googlesource.com/google-api-go-client
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
cannot build derivation '/nix/store/ilm4zs52hwwqafh61jnfqw5vnslrswcr-cloud-sql-proxy-1.11.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ilm4zs52hwwqafh61jnfqw5vnslrswcr-cloud-sql-proxy-1.11.drv' failed
```
