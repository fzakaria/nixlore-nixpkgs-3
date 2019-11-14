From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbis-open: init at 9.1.0
Date: Thu, 14 Nov 2019 16:57:56 +0000
Message-ID: <73282.r317111797@nixpkgs.nixlore.dev>
In-Reply-To: <73282@nixpkgs.nixlore.dev>
References: <73282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73282#pullrequestreview-317111797
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM (I can't think a better way, other than small additions)
executables seem to work
.so's all seem to be linked correctly

```
[3 built, 4 copied (8.0 MiB), 1.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/73282
1 package were build:
pbis-open
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-73282]$ nix path-info -Sh ./results/pbis-open
/nix/store/8hh11xi3y4xs0m7v2zcv0i5dickw060a-pbis-open-9.1.0      184.1M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
