From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osslsigncode: init at unstable-2019-07-25
Date: Thu, 22 Aug 2019 18:30:58 +0000
Message-ID: <67237.r278608880@nixpkgs.nixlore.dev>
In-Reply-To: <67237@nixpkgs.nixlore.dev>
References: <67237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67237#pullrequestreview-278608880
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
binary seems to work
leaf package :)

```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/67237
1 package were build:
osslsigncode
```
```
$ nix path-info -Sh ./results/osslsigncode
/nix/store/6gv714drl11ix7fdg8bp7422k7yfxf1k-osslsigncode-unstable-2019-07-25      72.6M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
