From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openra: 20180307 -> 20180923
Date: Sun, 30 Sep 2018 06:37:28 +0000
Message-ID: <47545.c425698634@nixpkgs.nixlore.dev>
In-Reply-To: <47545@nixpkgs.nixlore.dev>
References: <47545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47545#issuecomment-425698634
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds on NixOS.
> Unable to run on Ubuntu, could be a local problem.

There is a known bug about the game crashing at startup. The temporary workaround is to invoke it like this:

```bash
TERM=xterm openra
```
executable runs under these conditions on my system.
