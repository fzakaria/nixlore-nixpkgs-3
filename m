From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.elementpath: 1.3.3 -> 1.4.0
Date: Tue, 07 Jan 2020 17:48:12 +0000
Message-ID: <77216.r339399567@nixpkgs.nixlore.dev>
In-Reply-To: <77216@nixpkgs.nixlore.dev>
References: <77216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77216#pullrequestreview-339399567
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks xmlschema, I need to revisit this later

```
[4 built (3 failed), 0.0 MiB DL]
error: build of '/nix/store/xxcsilzjr9y8qx0d46ihfjxqsx5kp427-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77216
7 package failed to build:
python27Packages.xmlschema python37Packages.fints python37Packages.sepaxml python37Packages.xmlschema python38Packages.fints python38Packages.sepaxml python38Packages.xmlschema

3 package built:
python27Packages.elementpath python37Packages.elementpath python38Packages.elementpath
```
