From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.4.3 -> 1.5.0 [backport to stable]
Date: Sun, 12 Aug 2018 22:36:02 +0000
Message-ID: <44940.c412376647@nixpkgs.nixlore.dev>
In-Reply-To: <44940@nixpkgs.nixlore.dev>
References: <44940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44940#issuecomment-412376647
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 failure looks like a lack of resources on the build machine, so let's see how this works on hydra.

```
runtime: failed to create new OS thread (have 21 already; errno=11)
runtime: may need to increase max user processes (ulimit -u)
```
