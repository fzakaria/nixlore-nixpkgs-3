From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 01 Oct 2018 19:07:51 +0000
Message-ID: <47604.c426026282@nixpkgs.nixlore.dev>
In-Reply-To: <47604@nixpkgs.nixlore.dev>
References: <47604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47604#issuecomment-426026282
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bunch of the darwin failures are cause by a builder that ran out of disk space, restarting all the failed builds to get a better overview.

```
ld: not enough disk space for writing 'dblat1' for architecture x86_64
```
