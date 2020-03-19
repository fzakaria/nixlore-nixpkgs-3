From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: remove legacy cargo fetcher
Date: Thu, 19 Mar 2020 01:00:53 +0000
Message-ID: <82901.c600932008@nixpkgs.nixlore.dev>
In-Reply-To: <82901@nixpkgs.nixlore.dev>
References: <82901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82901#issuecomment-600932008
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note no package rebuilds:

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
...
Nothing changed
```
