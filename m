From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: 0.12.17 -> 1.0.0
Date: Wed, 18 Dec 2019 18:39:41 +0000
Message-ID: <75872.r334181296@nixpkgs.nixlore.dev>
In-Reply-To: <75872@nixpkgs.nixlore.dev>
References: <75872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75872#pullrequestreview-334181296
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to compile for me. Error is very similar to what ofBorg reports:
````
installing
Executing pipInstallPhase
/build/cleo-0.7.6/dist /build/cleo-0.7.6
Processing ./cleo-0.7.6-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement clikit<0.5.0,>=0.4.0 (from cleo==0.7.6) (from versions: none)
ERROR: No matching distribution found for clikit<0.5.0,>=0.4.0 (from cleo==0.7.6)
builder for '/nix/store/6f6y2vwgwr0zy48pxjphnkb1241wvc4i-python3.7-cleo-0.7.6.drv' failed with exit code 1
```
